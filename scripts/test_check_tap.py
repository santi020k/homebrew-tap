import hashlib
import io
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from check_tap import ROOT, check, select, validate_identity, verify_download


class TapChecks(unittest.TestCase):
    def test_download_checks_all_bytes_and_rejects_a_mismatch(self):
        payload = b"a" * (1024 * 1024) + b"b"
        url, _ = validate_identity((ROOT / "Casks/coolstead.rb").read_text())
        self.assertNotIn("#{version}", url)
        with patch("check_tap.urlopen", side_effect=lambda *args, **kwargs: io.BytesIO(payload)):
            verify_download(url, hashlib.sha256(payload).hexdigest())
            with self.assertRaisesRegex(ValueError, "SHA-256"):
                verify_download(url, hashlib.sha256(payload[:-1]).hexdigest())

    def test_current_identities(self):
        for path in (ROOT / "Formula").glob("*.rb"):
            validate_identity(path.read_text())
        for path in (ROOT / "Casks").glob("*.rb"):
            validate_identity(path.read_text())

    def test_untrusted_identity(self):
        text = '\n'.join((
            'version "1.2.0"',
            'sha256 "' + "7" + "0" * 63 + '"',
            'url "https://github.com/santi020k/coolstead-releases/releases/download/v#{version}/Coolstead-#{version}.dmg"',
        ))
        validate_identity(text)
        for bad in (text.replace('sha256 "7', 'sha256 "x'),
                    text.replace("https://github.com", "http://github.com"),
                    text.replace("santi020k/", "untrusted/"),
                    text.replace("v#{version}", "latest"),
                    text.replace('version "1.2.0"', 'version "latest"'),
                    text.replace('Coolstead-#{version}.dmg', 'Coolstead-1.0.0.dmg'),
                    text.replace('Coolstead-#{version}.dmg', 'Coolstead-11.2.0.dmg'),
                    text.replace('Coolstead-#{version}.dmg', 'Coolstead-1.2.00.dmg'),
                    text.replace('Coolstead-#{version}.dmg', 'Coolstead-1.2.0.1.dmg')):
            with self.subTest(source=bad[:30]), self.assertRaises(ValueError):
                validate_identity(bad)

    def test_selection(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            env = {key: value for key, value in os.environ.items() if not key.startswith("GIT_")}
            def git(*args):
                return subprocess.check_output(["git", *args], cwd=root, env=env, stderr=subprocess.PIPE).decode().strip()
            git("init", "-q")
            git("config", "user.name", "Fixture")
            git("config", "user.email", "fixture@example.test")
            for path in ("Formula/a.rb", "Casks/b.rb", "README.md"):
                file = root / path
                file.parent.mkdir(parents=True, exist_ok=True)
                file.write_text("initial")
            git("add", ".")
            git("commit", "-qm", "initial")
            base = git("rev-parse", "HEAD")
            (root / "README.md").write_text("documentation")
            git("add", ".")
            git("commit", "-qm", "docs")
            self.assertEqual(select(root, base), [])
            (root / "Formula/a.rb").write_text("updated")
            git("add", ".")
            git("commit", "-qm", "formula")
            self.assertEqual(select(root, base), ["Formula/a.rb"])
            self.assertEqual(select(root, "missing"), ["Casks/b.rb", "Formula/a.rb"])
            git("mv", "Formula/a.rb", "Formula/renamed.rb")
            git("commit", "-qm", "rename")
            self.assertEqual(select(root, base), ["Casks/b.rb", "Formula/renamed.rb"])
            base = git("rev-parse", "HEAD")
            (root / "unknown").write_text("unknown")
            git("add", ".")
            git("commit", "-qm", "unknown")
            self.assertEqual(select(root, base), ["Casks/b.rb", "Formula/renamed.rb"])

    def test_gate_rejects_selected_skips_and_failures(self):
        workflow = (ROOT / ".github/workflows/quality.yml").read_text()
        block = workflow.split("      - name: Require every selected check\n")[1].split("        run: |\n")[1]
        script = "\n".join(line[10:] for line in block.split("\n") if line.startswith(" " * 10))
        jobs = ("CHECKS", "PLAN", "HOMEBREW")
        for value in ("success", "failure", "cancelled", "skipped", ""):
            for name in jobs:
                for selected in ("true", "false", ""):
                    env = {**os.environ, **{job: "success" for job in jobs}, name: value,
                           "HOMEBREW_SELECTED": selected}
                    result = subprocess.run(["bash", "-e", "-c", script], env=env, capture_output=True)
                    passes = value == "success" or (name == "HOMEBREW" and value == "skipped" and selected == "false")
                    with self.subTest(job=name, result=value, selected=selected):
                        self.assertEqual(result.returncode == 0, passes)

    def test_symlink_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "link.rb").symlink_to(ROOT / "Casks/coolstead.rb")
            with self.assertRaises(ValueError):
                check(root, "link.rb")


if __name__ == "__main__":
    unittest.main()
