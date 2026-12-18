# Contributing

## Repository scope

Terminal product source, tests, and release archives live in
[santi020k/santi020k-theme](https://github.com/santi020k/santi020k-theme).
Coolstead and Doppel source and release automation are maintained separately,
while their public binaries live in
[santi020k/coolstead-releases](https://github.com/santi020k/coolstead-releases)
and [santi020k/doppel-releases](https://github.com/santi020k/doppel-releases).
This repository contains only Homebrew packaging metadata.

`Formula/santi020k-terminal.rb`, `Casks/coolstead.rb`, and `Casks/doppel.rb` are
generated and updated by their product release workflows; Doppel's release
fills in `templates/doppel.rb.in`. When adding a product, give it a section in
the README with its install command and add it to the upgrade commands. Do not
duplicate product source in this repository. Before proposing manual packaging
changes, run `brew style` and the relevant strict `brew audit` command.

## Quality 4 validation

This tap is unversioned: tooling changes target `main` through the normal pull
request workflow, not a new application release. Quality is pinned to 4.0.1 in
`.quality-version`. Install that release with:

```sh
curl --proto '=https' --tlsv1.2 -fsSL \
  https://raw.githubusercontent.com/santi020k/quality/v4.0.1/install.sh \
  | sh -s -- santi020k/quality v4.0.1
```

CI installs the same release through `.github/actions/setup-quality`, which
reads `.quality-version`, so changing that file upgrades every job.

`quality check` also checks spelling with
[Tilde](https://github.com/santi020k/tilde) 1.1.0, which needs no Node.js:

```sh
curl -fsSL https://raw.githubusercontent.com/santi020k/tilde/v1.1.0/install.sh \
  | sh -s -- santi020k/tilde v1.1.0
```

Accept a product or tool name with `tilde ignore <word>`, which adds it to
`tilde.toml`. CI installs the same release with Tilde's Action. Workflow and
Action changes are linted with [actionlint](https://github.com/rhysd/actionlint)
1.7.12 (`brew install actionlint` or
`go install github.com/rhysd/actionlint/cmd/actionlint@v1.7.12`).

Run `python3 -m unittest discover -s scripts -p 'test_*.py'` and
`python3 scripts/check_tap.py` locally, or run `quality check`.
Run `python3 scripts/quality_impact_test.py` with Quality on `PATH` to exercise
the committed shadow policy.
The checks compile Ruby syntax without evaluating packaging code and enforce a
literal SHA-256 plus a matching, versioned Santiago-owned GitHub release asset
URL. They do not download archives, install software, verify notarization, or
replace the strict Homebrew audits required for packaging changes.

CI runs `quality stack check` and `quality check`. A pull request checks only
what changed since its base: the packaging task runs when a formula, cask or
`scripts/check_tap.py` changes, and the fixtures when packaging or `scripts/`
changes. A change to `quality.yml` runs everything. Release branches, pushes to
main and manual runs check the whole tap. Locally, Quality reuses a task's last
pass while its declared inputs are unchanged; CI starts without that cache, so
a changed checksum or upstream URL is always checked again.

Quality's conservative impact graph records shadow plans alongside these
checks; it does not execute the graph or bypass the full publication gates.
The stable aggregate fails if either validation or planning fails, is cancelled,
or is skipped. Superseded validation is cancelled. Product release automation
continues to generate formulae and casks; this change publishes nothing.
To recover, revert the tooling change and rerun full packaging checks without
changing published asset identities or formula/cask versions.

## Commit hooks

Commit messages follow Conventional Commits, with the standard rules in
`.commitlintrc.json`. Run `quality hooks install` once: the `pre-commit` hook
runs `quality check --changed` on your local changes, the `commit-msg` hook
runs `quality commit check`, which reads those rules without Node.js, and the
`pre-push` hook runs the complete `quality check` gate. Missing tools and
invalid commit messages fail explicitly; never bypass the hooks.

Pull requests are squash-merged, so their titles follow the same rules; the PR
title workflow checks them with the rules from the base branch. To have
[Commitprompt](https://commitprompt.santi020k.com) 2.0.0 write a message from
the staged changes, run `npx @santi020k/commitprompt@2.0.0` (Node.js 22.18 or
newer). It is optional and reads the same `.commitlintrc.json`. Ruby/Python
validation itself does not require Node.js.
