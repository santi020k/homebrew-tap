<h1 align="center">Santi020k Homebrew Tap</h1>

<p align="center">Homebrew packages for apps and developer tools by Santiago Molina.</p>

<p align="center">
  <a href="https://brew.sh"><img src="https://img.shields.io/badge/Homebrew-santi020k%2Ftap-945df4?style=flat-square&logo=homebrew&logoColor=white" alt="Homebrew tap: santi020k/tap"></a>
  <a href="https://github.com/santi020k/homebrew-tap/actions/workflows/quality.yml"><img src="https://github.com/santi020k/homebrew-tap/actions/workflows/quality.yml/badge.svg" alt="Tap quality checks"></a>
  <a href="https://github.com/santi020k/santi020k-theme/releases?q=santi020k-terminal-v&expanded=true"><img src="https://img.shields.io/github/v/release/santi020k/santi020k-theme?filter=santi020k-terminal-v*&label=Terminal&style=flat-square&color=945df4" alt="Latest Santi020k Terminal release"></a>
  <a href="https://github.com/santi020k/coolstead-releases/releases/latest"><img src="https://img.shields.io/github/v/release/santi020k/coolstead-releases?label=Coolstead&style=flat-square&color=6319be" alt="Latest Coolstead release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-6319be?style=flat-square" alt="License: MIT"></a>
</p>

<p align="center">
  <a href="#pick-your-tool">Tools</a> ·
  <a href="#quick-install">Quick install</a> ·
  <a href="#santi020k-terminal">Terminal</a> ·
  <a href="#coolstead">Coolstead</a> ·
  <a href="#doppel">Doppel</a> ·
  <a href="#tilde">tilde</a> ·
  <a href="#keep-it-current">Updates</a> ·
  <a href="#troubleshooting">Troubleshooting</a> ·
  <a href="#development">Contributing</a>
</p>

## Pick your tool

| Tool | What you get | Package |
| --- | --- | --- |
| **[Santi020k Terminal](https://theme.santi020k.com/terminal/)** | Monochrome terminal colors, violet accents, Starship prompts, and managed shell integration. | [`santi020k-terminal`](Formula/santi020k-terminal.rb) · formula |
| **[Coolstead](https://coolstead.santi020k.com/)** | A signed and notarized native macOS thermal monitor with conservative fan control. | [`coolstead`](Casks/coolstead.rb) · cask |
| **[Doppel](https://doppel.santi020k.com/)** | Separate profiles for Mac apps, each with its own name and Dock badge. | [`doppel`](Casks/doppel.rb) · cask |
| **[tilde](https://tilde.santi020k.com/)** | A fast spell checker for source code and documentation, for macOS and Linux. | [`tilde`](Formula/tilde.rb) · formula |

## Quick install

Install [Homebrew](https://brew.sh), then run `brew tap santi020k/tap` once. Choose the package you want:

| Package | Install command |
| --- | --- |
| Santi020k Terminal | `brew install santi020k/tap/santi020k-terminal` |
| Coolstead | `brew install --cask santi020k/tap/coolstead` |
| Doppel | `brew install --cask santi020k/tap/doppel` |
| tilde | `brew install santi020k/tap/tilde` |

If Homebrew asks you to trust a package, use `brew trust --cask santi020k/tap/<name>` for an app or `brew trust --formula santi020k/tap/<name>` for a formula.

> **About trust:** Current Homebrew versions require explicit approval before
> loading third-party packaging code. Review the package you plan to install,
> then trust that formula or cask only—not the entire tap. On older Homebrew
> versions without `brew trust`, omit the trust step.

## Santi020k Terminal

<p align="center">
  <a href="https://theme.santi020k.com/terminal/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/santi020k/santi020k-theme/main/packages/santi020k-terminal-theme/assets/previews/starship-dark.svg">
      <img src="https://raw.githubusercontent.com/santi020k/santi020k-theme/main/packages/santi020k-terminal-theme/assets/previews/starship-light.svg" alt="Generated Santi020k Starship prompt reference with coordinated terminal colors" width="1200">
    </picture>
  </a>
</p>

_Dark and light prompt references from [Santi020k Theme](https://github.com/santi020k/santi020k-theme).
Your active font and terminal settings determine the final rendering._

### Configure your workspace

After [installing the formula](#quick-install), run `santi020k-terminal configure`.
The guided setup lets you choose your shell, prompt preset, terminal, and palette.
Homebrew installs the CLI and dependencies without editing your shell rc file.
Run **`configure` or `install`** when you are ready to apply shell integration.
Existing managed Zsh and prompt files are backed up, and the rest of your shell
rc file is preserved. The repair command also applies shell changes; see the
warning under [Troubleshooting](#troubleshooting) before using it.


**Finish the font setup.** For the rich prompt, install the recommended Nerd Font:

```sh
brew install --cask font-caskaydia-cove-nerd-font
```

Then select **CaskaydiaCove Nerd Font** in your terminal's active profile and open
a new tab. Installing a font does not select it.

<details>
<summary>Terminal options and useful commands</summary>

| Choose your layer | Available options |
| --- | --- |
| **Shell** | Zsh, Bash, Fish, or all three |
| **Prompt** | Rich icons, portable labels, or a minimal layout |
| **Colors** | Dark and light palettes for iTerm2, Ghostty, Kitty, WezTerm, Alacritty, and Windows Terminal |
| **Setup style** | Guided configuration or explicit CLI commands |

```sh
# Install only the managed Zsh setup, without the guided prompts.
santi020k-terminal install zsh

# Switch to text labels instead of application icons.
santi020k-terminal preset use portable

# Inspect a terminal color install before applying it.
santi020k-terminal colors install ghostty dark --dry-run

# Inspect managed state and check dependencies, fonts, and completion permissions.
santi020k-terminal status
santi020k-terminal doctor
```

Portable and minimal presets still use Powerline separators; they are not ASCII
fallbacks. Shell integration can follow macOS light/dark appearance, while terminal
color profiles are installed separately through the CLI or terminal settings.

</details>

[Explore the theme](https://theme.santi020k.com/terminal/) ·
[Guided setup](https://theme.santi020k.com/terminal/configure/) ·
[Installation guide](https://theme.santi020k.com/terminal/docs/) ·
[CLI reference](https://theme.santi020k.com/terminal/docs/cli/)

## Coolstead

A native macOS thermal monitor and conservative fan controller for **macOS Sonoma
14 or newer**. Install the [Coolstead cask](#quick-install), then open the app from
Applications.

| Choose your level of access | What to expect |
| --- | --- |
| **Monitoring** | Works without fan-control access. |
| **Fan control** | Optional; requires administrator approval. Follow the app's setup instructions. |
| **Hardware** | Support varies by Mac model. |
| **Updates** | Homebrew installations stay managed by `brew upgrade --cask santi020k/tap/coolstead`. |

The cask downloads the immutable, versioned DMG from the official release
repository and verifies its SHA-256 digest. macOS also checks the app's Developer
ID signature and notarization when it opens.

> **Before removing Coolstead:** disable cooling and quit the app so every fan
> returns to macOS automatic control.

[Explore Coolstead](https://coolstead.santi020k.com/) ·
[Releases and downloads](https://github.com/santi020k/coolstead-releases/releases/latest) ·
[Release integrity and safety](https://github.com/santi020k/coolstead-releases#safety)

## Doppel

On Apple silicon Macs running macOS 14 or later, the cask installs Doppel.app and the `doppel` CLI. Open **New doppel** to give an installed app a profile name and badge, or run `doppel help` for command-line options.

[User guide](https://doppel.santi020k.com/guide/) · [Mac releases](https://github.com/santi020k/doppel-releases/releases/latest)

## tilde

A spell checker for source code and documentation, on macOS and Linux, on arm64
and x64. The formula installs the `tilde` binary from the official GitHub release
of its platform and verifies its SHA-256 digest. Run `tilde check` in a project.

[Documentation](https://tilde.santi020k.com/docs/) · [Releases](https://github.com/santi020k/tilde/releases/latest)

## Keep it current

Update Homebrew's metadata:

```sh
brew update
```

Then upgrade only the tool you use:

| Tool | Upgrade command |
| --- | --- |
| Terminal CLI and assets | `brew upgrade santi020k/tap/santi020k-terminal` |
| Coolstead app | `brew upgrade --cask santi020k/tap/coolstead` |
| Doppel app and CLI | `brew upgrade --cask santi020k/tap/doppel` |
| tilde | `brew upgrade santi020k/tap/tilde` |

After a terminal upgrade, refresh your managed shell setup with
`santi020k-terminal install zsh`. Substitute `bash`, `fish`, or `all` to match your
original setup.

<details>
<summary>Removing a tool</summary>

Remove the managed terminal configuration before removing its CLI:

```sh
santi020k-terminal uninstall
brew uninstall santi020k/tap/santi020k-terminal
```

Managed integration is removed while backups and Homebrew dependencies remain.
To remove Coolstead independently, first disable cooling and quit the app so fans
return to macOS automatic control:

```sh
brew uninstall --cask santi020k/tap/coolstead
```

</details>

## Troubleshooting

- **Homebrew refuses an untrusted package:** review the formula or cask, then use
  the corresponding scoped `brew trust` command above. Do not trust unrelated
  packages just to suppress a warning.
- **Boxes or broken prompt icons:** select the Nerd Font in the active terminal
  profile, including a separate non-ASCII font override if enabled.
- **Insecure Zsh completion paths:** run `santi020k-terminal doctor` to inspect
  permissions without changing configuration. `santi020k-terminal doctor --fix`
  offers targeted, consent-based permission repairs, but **also refreshes managed
  Zsh configuration and may create or append a source line to `.zshrc`, even for
  a Bash or Fish setup**. Review those shell changes before using repair. Do not
  recursively change Homebrew permissions or disable completion security.
- **Coolstead fan control is unavailable:** monitoring does not require fan-control
  access. Fan control is optional, needs administrator approval, and depends on
  your Mac's hardware support; follow the app's setup instructions.

For product issues, use the
[terminal source repository](https://github.com/santi020k/santi020k-theme/issues)
or [Coolstead releases](https://github.com/santi020k/coolstead-releases).
For tap-specific packaging problems, [open a packaging issue](https://github.com/santi020k/homebrew-tap/issues/new?template=package_issue.yml).

## Security

Release archives and DMGs are versioned and checksum-pinned. Do not install a
package whose downloaded archive does not match its formula or cask SHA-256.
Report suspected package-source, checksum, or update-channel vulnerabilities
through [private vulnerability reporting](https://github.com/santi020k/homebrew-tap/security/advisories/new),
not a public issue.

<details>
<summary>Maintaining this tap</summary>

### Development

Terminal product source, tests, and release archives live in
[santi020k/santi020k-theme](https://github.com/santi020k/santi020k-theme).
Coolstead source and release automation are maintained separately, while its
public binaries live in
[santi020k/coolstead-releases](https://github.com/santi020k/coolstead-releases).
This repository contains only Homebrew packaging metadata.

Product release workflows maintain the packages in `Formula/` and `Casks/`. When adding a product, link its package in the catalog and include its install and upgrade commands above. Do not duplicate product source in
this repository. Before proposing manual packaging changes, run `brew style`
and the relevant strict `brew audit` command.

### Quality v2 validation

This tap is unversioned: tooling changes target `main` through the normal pull
request workflow, not a new application release. Quality is pinned to 2.0.0 in
`.quality-version`; the installer uses its immutable release revision.

Run `python3 -m unittest discover -s scripts -p 'test_*.py'` and
`python3 scripts/check_tap.py` locally, or run `quality check` with Quality 2.
Run `python3 scripts/quality_impact_test.py` with Quality 2 on `PATH` to exercise
the committed shadow policy.
The checks compile Ruby syntax without evaluating packaging code and enforce a
literal SHA-256 for each versioned Santiago-owned GitHub release asset URL. A
formula may download one asset for each platform; every URL must come from the
same release, and an asset filename that names a version must name that one.
They do not download archives, install software, verify notarization, or replace
the strict Homebrew audits required for packaging changes.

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

</details>

## License

Tap metadata is [MIT licensed](LICENSE). Product licenses are defined in their
respective source repositories and release artifacts.

Maintained by [Santiago Molina](https://santi020k.com).
