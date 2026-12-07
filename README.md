<p align="center">
  <a href="README.md">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/assets/readme/hero-dark.svg">
      <img src="docs/assets/readme/hero-light.svg" alt="Santi020k Homebrew Tap — Your terminal. Ready to make things." width="1200" height="360">
    </picture>
  </a>
</p>

<h1 align="center">Santi020k Homebrew Tap</h1>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-13967e?style=flat-square" alt="License: MIT"></a>
  <a href="README.md"><img src="https://img.shields.io/badge/distribution-Homebrew-6319be?style=flat-square" alt="Distribution: Homebrew"></a>
</p>

Homebrew formulae for Santi020k developer tools.

[Terminal website](https://terminal.santi020k.com) ·
[Product source](https://github.com/santi020k/santi020k-theme) ·
[Tap releases](https://github.com/santi020k/homebrew-tap/releases) ·
[Issues](https://github.com/santi020k/homebrew-tap/issues)

**Explore:** [Install Santi020k Terminal](#install-santi020k-terminal) · [Upgrade](#upgrade) · [Development](#development)

## Install Santi020k Terminal

```sh
brew install santi020k/tap/santi020k-terminal
santi020k-terminal install
```

The formula installs the Santi020k terminal CLI, terminal color presets, Starship configurations, curated Zsh setup, and their Homebrew dependencies.

## Upgrade

```sh
brew update
brew upgrade santi020k-terminal
santi020k-terminal update
```

## Development

Product source, tests, and release archives live in [santi020k/santi020k-theme](https://github.com/santi020k/santi020k-theme). This repository contains only Homebrew packaging metadata.

`Formula/santi020k-terminal.rb` is generated and updated by the terminal release workflow. Do not duplicate the product source in this repository.

## Find your next step

| Resource | Use it for |
| --- | --- |
| [Formulae](Formula) | CLI packaging metadata. |

## License

MIT. See [LICENSE](LICENSE).
