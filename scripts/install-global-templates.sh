#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  install-global-templates.sh [--codex] [--claude] [--force]

Behavior:
  - installs personal global templates into the current user's home directory
  - writes ~/.codex/config.toml when --codex is passed
  - writes ~/.claude/CLAUDE.md when --claude is passed
  - installs both if neither flag is passed
  - does not overwrite existing files unless --force is passed
EOF
}

install_codex=0
install_claude=0
force=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --codex)
      install_codex=1
      shift
      ;;
    --claude)
      install_claude=1
      shift
      ;;
    --force)
      force=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unexpected argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ $install_codex -eq 0 && $install_claude -eq 0 ]]; then
  install_codex=1
  install_claude=1
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"
templates_root="$repo_root/templates/global"

copy_file() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [[ -e "$dest" && $force -ne 1 ]]; then
    echo "skip  $dest"
    return
  fi

  cp "$src" "$dest"
  echo "write $dest"
}

if [[ $install_claude -eq 1 ]]; then
  copy_file "$templates_root/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
fi

if [[ $install_codex -eq 1 ]]; then
  copy_file "$templates_root/codex/config.toml" "$HOME/.codex/config.toml"
fi

echo
echo "Global template install complete"
