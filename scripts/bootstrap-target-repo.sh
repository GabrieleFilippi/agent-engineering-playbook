#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  bootstrap-target-repo.sh TARGET_DIR [--codex] [--claude] [--force]

Behavior:
  - installs shared AI workflow templates into TARGET_DIR/docs/ai
  - installs Codex templates when --codex is passed
  - installs Claude Code templates when --claude is passed
  - installs both Codex and Claude Code templates if neither flag is passed
  - does not overwrite existing files unless --force is passed
EOF
}

if [[ $# -lt 1 ]]; then
  usage
  exit 1
fi

target_dir=""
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
      if [[ -z "$target_dir" ]]; then
        target_dir="$1"
        shift
      else
        echo "Unexpected argument: $1" >&2
        usage
        exit 1
      fi
      ;;
  esac
done

if [[ -z "$target_dir" ]]; then
  usage
  exit 1
fi

if [[ $install_codex -eq 0 && $install_claude -eq 0 ]]; then
  install_codex=1
  install_claude=1
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"
templates_root="$repo_root/templates"

mkdir -p "$target_dir"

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

copy_shared() {
  copy_file "$templates_root/shared/project-brief.md" "$target_dir/docs/ai/project-brief.md"
  copy_file "$templates_root/shared/execution-plan.md" "$target_dir/docs/ai/execution-plan.md"
  copy_file "$templates_root/shared/new-project-checklist.md" "$target_dir/docs/ai/new-project-checklist.md"
  copy_file "$templates_root/shared/repo-onboarding-checklist.md" "$target_dir/docs/ai/repo-onboarding-checklist.md"
  copy_file "$templates_root/shared/code-review-checklist.md" "$target_dir/docs/ai/code-review-checklist.md"
  copy_file "$templates_root/shared/worklog.md" "$target_dir/docs/ai/worklog.md"
}

copy_codex() {
  copy_file "$templates_root/codex/AGENTS.md" "$target_dir/AGENTS.md"
  copy_file "$templates_root/codex/.codex/README.md" "$target_dir/.codex/README.md"
  copy_file "$templates_root/codex/.agents/skills/repo-onboarding/SKILL.md" "$target_dir/.agents/skills/repo-onboarding/SKILL.md"
  copy_file "$templates_root/codex/.agents/skills/pr-review/SKILL.md" "$target_dir/.agents/skills/pr-review/SKILL.md"
}

copy_claude() {
  copy_file "$templates_root/claude/CLAUDE.md" "$target_dir/CLAUDE.md"
  copy_file "$templates_root/claude/.claude/README.md" "$target_dir/.claude/README.md"
  copy_file "$templates_root/claude/.claude/settings.json.example" "$target_dir/.claude/settings.json.example"
  copy_file "$templates_root/claude/.claude/skills/repo-onboarding/SKILL.md" "$target_dir/.claude/skills/repo-onboarding/SKILL.md"
  copy_file "$templates_root/claude/.claude/skills/pr-review/SKILL.md" "$target_dir/.claude/skills/pr-review/SKILL.md"
}

copy_shared

if [[ $install_codex -eq 1 ]]; then
  copy_codex
fi

if [[ $install_claude -eq 1 ]]; then
  copy_claude
fi

echo
echo "Bootstrap complete for: $target_dir"
