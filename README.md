# Santi020k Homebrew Tap

Homebrew formulae for Santi020k developer tools.

Santi020k Terminal is part of the
[Santi020k theme project](https://github.com/santi020k/santi020k-theme).
Start with the [Terminal website](https://theme.santi020k.com/terminal/) and
[configuration guide](https://theme.santi020k.com/terminal/configure/).

## Install Santi020k Terminal

```sh
brew install santi020k/tap/santi020k-terminal && \
  brew install --cask font-caskaydia-cove-nerd-font && \
  santi020k-terminal configure
```

The formula installs the Santi020k terminal CLI, terminal color presets,
Starship configurations, curated Zsh setup, and their Homebrew dependencies.
The font is installed separately by the cask above. `configure` is the existing
setup command: it creates backed-up configuration under `~/.config` and adds
one source line to your selected shell rc file. Homebrew itself does not modify
your shell configuration.

### Select the font in your terminal

Installing a font does not select it for your terminal. Choose **CaskaydiaCove
Nerd Font** in each terminal app/profile you use:

- **iTerm2:** Settings → Profiles → Text → Font. If **Use a different font for
  non-ASCII text** is enabled, select the same Nerd Font for the non-ASCII font
  too, or disable that option so both use the main font.
- **Apple Terminal:** Settings → Profiles → Text → Font → Change. Apply it to
  the profile you actually use (and make that profile the default if desired).
- **VS Code integrated terminal:** set `terminal.integrated.fontFamily` to
  `"CaskaydiaCove Nerd Font"` in Settings or `settings.json`. The editor font
  setting does not control the integrated terminal.

Open a new terminal session after configuration. If the font is missing from
its picker, quit and reopen the terminal app after installing the font.

### Troubleshooting

#### Squares, missing icons, or broken prompt separators

Check the active profile and font selection above, including the separate
non-ASCII font in iTerm2. A font being installed is not enough: the terminal
must render the prompt with it. The `portable` preset still uses Powerline
glyphs; it is **not** an ASCII fallback and still needs a font with those glyphs.
CaskaydiaCove Nerd Font covers the Powerline separators and Nerd Font icons.

#### Zsh warns about insecure directories (`compinit`)

Diagnose the exact paths first, in Zsh:

```zsh
autoload -Uz compaudit
compaudit
ls -ld /opt/homebrew/share
```

If `compaudit` lists `/opt/homebrew/share`, inspect its owner and permissions.
Only when that exact directory is owned by your current user and is writable
by group or others, remove those write permissions:

```zsh
if [ -d /opt/homebrew/share ] && [ ! -L /opt/homebrew/share ] && [ -O /opt/homebrew/share ]; then
  chmod go-w /opt/homebrew/share
else
  printf "%s\n" "Not changing permissions: /opt/homebrew/share must be a real directory owned by the current user."
fi
```

Run `compaudit` again, then open a new Zsh session after resolving its findings.
This is a targeted fix for `/opt/homebrew/share`, not for every completion path.
If it is not owned by you, or other paths are reported, investigate those paths
with the owner/administrator instead. Do not run recursive permission changes,
blind `sudo` commands, or bypass/disable the `compinit` security check.

#### Opt-in dependency/font installation and repair

The current CLI already supports `doctor --fix --yes` to opt in to installing
missing dependencies/fonts and applying supported repairs:

```sh
santi020k-terminal doctor --fix --yes
```

`--yes` accepts the actions without interactive confirmation. Run
`santi020k-terminal doctor` for a read-only report and review the release
documentation before opting in. Installing the font does not select it in your
terminal; follow the font-selection steps above.

Only the targeted completion-directory permission repair is new in the pending
Santi020k Terminal 1.1.1 release; do not assume that repair is available in the current stable
CLI. Until that release is published and available through this tap, use the
manual `compaudit` diagnosis and ownership-guarded fix above. After publication,
run `brew update` and `brew upgrade santi020k-terminal`, then check
`santi020k-terminal version` and the release documentation before relying on
that new repair. Never bypass Zsh security checks.

## Install Coolstead

```sh
brew install --cask santi020k/tap/coolstead
```

Coolstead is a signed and notarized macOS thermal monitor and conservative fan
controller. Its cask uses the immutable, versioned DMG and exact SHA-256 digest
published in
[santi020k/coolstead-releases](https://github.com/santi020k/coolstead-releases).

## Upgrade

```sh
brew update
brew upgrade santi020k-terminal
brew upgrade --cask coolstead
santi020k-terminal update
```

## Development

Terminal product source, tests, and release archives live in
[santi020k/santi020k-theme](https://github.com/santi020k/santi020k-theme).
Coolstead source and release automation are maintained separately, while its
public binaries live in
[santi020k/coolstead-releases](https://github.com/santi020k/coolstead-releases).
This repository contains only Homebrew packaging metadata.

`Formula/santi020k-terminal.rb` and `Casks/coolstead.rb` are generated and
updated by their product release workflows. Do not duplicate product source in
this repository. Before proposing manual packaging changes, run `brew style`
and the relevant strict `brew audit` command.

## Security

Do not install a package whose downloaded archive does not match the formula or
cask SHA-256. Report suspected package-source, checksum, or update-channel
vulnerabilities through GitHub's private vulnerability reporting instead of a
public issue.

## Quality v2 validation

This tap is unversioned: tooling changes target `main` through the normal pull
request workflow, not a new application release. Quality is pinned to 2.0.0 in
`.quality-version`; the installer uses its immutable release revision.

Run `python3 -m unittest discover -s scripts -p 'test_*.py'` and
`python3 scripts/check_tap.py` locally, or run `quality check` with Quality 2.
Run `python3 scripts/quality_impact_test.py` with Quality 2 on `PATH` to exercise
the committed shadow policy.
The checks compile Ruby syntax without evaluating packaging code and enforce a
literal SHA-256 plus a matching, versioned Santiago-owned GitHub release asset
URL. They do not download archives, install software, verify notarization, or
replace the strict Homebrew audits required for packaging changes.

Pull requests validate only changed existing formula/cask files. Renames,
deletions, shared tooling, unknown inputs and missing history broaden to all
remaining packaging sources. README/license-only changes still run regression
fixtures. Pushes to main and manual validation always run the full tap check.
Independent files are checked with at most two concurrent Ruby processes; no
persistent cache can hide changed checksums or upstream metadata.

Quality's conservative impact graph records shadow plans alongside these
checks; it does not execute the graph or bypass the full publication gates.
The stable aggregate fails if either validation or planning fails, is cancelled,
or is skipped. Superseded validation is cancelled. Product release automation
continues to generate formulae and casks; this change publishes nothing.
To recover, revert the tooling change and rerun full packaging checks without
changing published asset identities or formula/cask versions.

### Commit hooks

The existing Quality-managed `commit-msg` hook delegates to
[`@santi020k/commitprompt`](https://www.npmjs.com/package/@santi020k/commitprompt)
1.1.0, using its standard Conventional Commit rules. Contributors who commit need
Node.js 22.18 or newer and `commitprompt` on `PATH` (for example,
`npm install --global @santi020k/commitprompt@1.1.0`); an existing installation is
sufficient. This is a developer CLI prerequisite, not an application dependency
or a new package-manager stack for the tap. The `pre-push` hook runs the complete
`quality check` gate. Missing tools and invalid commit messages fail explicitly;
never bypass the hooks. Ruby/Python validation itself does not require Node.js.
