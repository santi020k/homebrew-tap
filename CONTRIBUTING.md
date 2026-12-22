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
duplicate product source in this repository. `quality check` runs `brew style`
on every formula and cask, and CI also audits and downloads each changed one,
as described below.

## Quality 4 validation

This tap is unversioned: tooling changes target `main` through the normal pull
request workflow, not a new application release. Quality is pinned to 4.5.1 in
`.quality-version`. Install that release with:

```sh
curl --proto '=https' --tlsv1.2 -fsSL \
  https://raw.githubusercontent.com/santi020k/quality/v4.5.1/install.sh \
  | sh -s -- santi020k/quality v4.5.1
```

CI installs the same release through `santi020k/quality/actions/setup-quality`, which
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
the committed impact policy.

Run `quality ci local` for the complete pre-push gate. It checks the tool versions,
runs the repository checks and impact fixtures, then streams the public release
downloads and checks their SHA-256 digests against this checkout. This works even
when Homebrew loads a different checkout. CI also runs Homebrew's strict online
audit in a disposable runner where it can link and trust the proposed tap.
The packaging task compiles Ruby syntax without evaluating packaging code and
enforces a literal SHA-256 plus a matching, versioned Santiago-owned GitHub
release asset URL. The Homebrew style task runs `brew style` on `Formula/` and
`Casks/` with Homebrew's developer commands, without turning developer mode on.

CI runs `quality stack check` and `quality check`. A pull request checks only
what changed since its base: the packaging task runs when a formula, cask or
`scripts/check_tap.py` changes, and the fixtures when packaging or `scripts/`
changes. A change to `quality.yml` runs everything. Release branches, pushes to
main and manual runs check the whole tap. Locally, Quality reuses a task's last
pass while its declared inputs are unchanged; CI starts without that cache, so
a changed checksum or upstream URL is always checked again.

`quality-impact.json` decides which Homebrew checks a change needs. A change to
`Formula/` selects the formulae, one to `Casks/` or `templates/` the casks, and
one to `.github/`, `scripts/` or the Quality configuration both. Documentation,
`tilde.toml` and `.commitlintrc.json` select neither, and any other path selects
both. CI plans on Linux, then runs the selected nodes on macOS with
`quality impact run`, where `scripts/brew-check.sh` runs `brew style`,
`brew audit --strict --online` and `brew fetch --force` for each package. The
fetch downloads the release asset and fails unless it matches the committed
SHA-256. Nothing is installed. The script needs this checkout to be the tap
that Homebrew loads as `santi020k/tap`, which CI arranges.

The `Required checks` job fails if the checks, the plan, or a selected Homebrew
job fails, is cancelled, or is skipped; the Homebrew job may skip only when the
plan selected nothing. Doppel's release merges its cask pull request after that
job passes, so keep the workflow file and job name. Superseded validation is
cancelled. Product release automation continues to generate formulae and casks.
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
