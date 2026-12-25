#!/bin/sh
# Check every formula or cask of this tap with Homebrew itself: style, a strict
# online audit, and a download that must match the committed SHA-256. Nothing is
# installed. Homebrew audits and fetches packages by name, so this checkout has
# to be the santi020k/tap that Homebrew loads; CI links it there.
set -eu

case "${1:-}" in
  formula) folder=Formula ;;
  cask) folder=Casks ;;
  *)
    echo "usage: scripts/brew-check.sh formula|cask" >&2
    exit 2
    ;;
esac
kind=$1

root=$(cd "$(dirname "$0")/.." && pwd -P)
tap=$(cd "$(brew --repository santi020k/tap)" 2>/dev/null && pwd -P) || tap=
if [ "$tap" != "$root" ]; then
  echo "Homebrew loads santi020k/tap from '${tap:-nowhere}', not this checkout ($root)." >&2
  echo "Run this in CI, or link the checkout there first." >&2
  exit 2
fi

# Developer commands without turning developer mode on for later brew commands.
export HOMEBREW_DEVELOPER=1 HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ANALYTICS=1 HOMEBREW_NO_ENV_HINTS=1

set --
for file in "$root/$folder"/*.rb; do
  [ -e "$file" ] || continue
  set -- "$@" "santi020k/tap/$(basename "$file" .rb)"
done
if [ "$#" -eq 0 ]; then
  echo "No $kind in $folder/."
  exit 0
fi

brew style "--$kind" "$@"
brew audit --strict --online "--$kind" "$@"
brew fetch --force "--$kind" "$@"
