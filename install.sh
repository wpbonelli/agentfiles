#!/usr/bin/env bash
# Symlink agents/AGENTS.md and agents/skills/* into ~/.claude and ~/.gemini/config.
# Existing files are backed up.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)/agents"
link() {
  if [[ -e "$2" && ! -L "$2" ]]; then mv "$2" "$2.bak.$(date +%Y%m%d%H%M%S)"; echo "backed up $2"; fi
  ln -sfn "$1" "$2"; echo "$2 -> $1"
}
install_target() {
  local dst="$1" rules="$2"
  mkdir -p "$dst/skills"
  link "$src/AGENTS.md" "$dst/$rules"
  for d in "$src"/skills/*/; do
    link "${d%/}" "$dst/skills/$(basename "$d")"
  done
}
install_target "$HOME/.claude" "CLAUDE.md"
install_target "$HOME/.gemini/config" "AGENTS.md"
