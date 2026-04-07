# Current Landscape Snapshot

Verified on 2026-04-07.

## OpenAI

- OpenAI's current general recommendation on the main models page is to start with `gpt-5.4` for complex reasoning and coding.
- The same page lists `gpt-5.4-mini` as a strong lower-latency option for coding, computer use, and subagents.
- OpenAI's model pages list `gpt-5.3-codex` as the most capable Codex-optimized model at the time of verification.
- OpenAI's Codex best-practices guidance emphasizes four-part prompts, `AGENTS.md`, tight approvals by default, MCP for external context, skills for repeatable workflows, and one thread per task.

## Anthropic

- Claude Code currently exposes direct commands for context (`/context`), cost (`/cost`), effort (`/effort`), permissions (`/permissions`), plan mode (`/plan`), hooks (`/hooks`), and memory (`/memory`).
- Claude Code currently documents project, user, and local memory layers around `CLAUDE.md`.
- Anthropic documents built-in Explore, Plan, and general-purpose subagents, with Explore optimized for fast read-only codebase search.
- Claude Code's skills, hooks, MCP, plugins, and GitHub Actions cover most advanced automation patterns without needing ad hoc prompt engineering for every repetition.

## Practical Inference

For most teams, the strongest baseline in 2026 is:

- durable repo instructions
- a small set of project-local skills
- explicit plan and review templates
- worktrees for parallel work
- minimal MCP integrations
- higher effort only on truly risky tasks
