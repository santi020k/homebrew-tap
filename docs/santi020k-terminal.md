# Santi020k Terminal: setup and troubleshooting

Homebrew-specific notes for [Santi020k Terminal](https://theme.santi020k.com/terminal/).
Install it with the command in the [tap README](../README.md#santi020k-terminal);
the [configuration guide](https://theme.santi020k.com/terminal/configure/) covers
presets and options.

The formula installs the Santi020k terminal CLI, terminal color presets,
Starship configurations, curated Zsh setup, and their Homebrew dependencies.
The font is installed separately by the `font-caskaydia-cove-nerd-font` cask.

## Select the font in your terminal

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

## Troubleshooting

### Squares, missing icons, or broken prompt separators

Check the active profile and font selection above, including the separate
non-ASCII font in iTerm2. A font being installed is not enough: the terminal
must render the prompt with it. The `portable` preset still uses Powerline
glyphs; it is **not** an ASCII fallback and still needs a font with those glyphs.
CaskaydiaCove Nerd Font covers the Powerline separators and Nerd Font icons.

### Zsh warns about insecure directories (`compinit`)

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

### Opt-in dependency/font installation and repair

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
