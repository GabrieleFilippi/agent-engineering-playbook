# Personal Global Setup

Use global configuration for stable personal preferences that should apply across projects.

## Claude Code

Anthropic documents `~/.claude/CLAUDE.md` as user memory loaded automatically across projects.

Good content for this file:

- personal workflow preferences
- communication style preferences
- common review habits
- broad coding rules that are safe everywhere

Bad content:

- project-specific architecture
- per-task notes
- secrets
- long copied docs

Use the template in `templates/global/claude/CLAUDE.md`.

## Codex

OpenAI documents `~/.codex/config.toml` as the user-level config file for personal defaults, with project overrides in `.codex/config.toml`.

Good global defaults:

- default model
- default reasoning effort
- approval policy
- sandbox mode
- general personality or verbosity

Keep project-specific behavior out of the global file whenever possible.

Use the template in `templates/global/codex/config.toml`.

## Install The Global Templates

```bash
./scripts/install-global-templates.sh
```

By default the script does not overwrite existing files. Pass `--force` only if you intentionally want to replace your current global setup.

## Important Distinction

Global setup is for your personal baseline.

Project-local files still matter more for repository-specific constraints:

- `AGENTS.md`
- `CLAUDE.md`
- `docs/ai/*`
- project-local skills, rules, hooks, and subagents
