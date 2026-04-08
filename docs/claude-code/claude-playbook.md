# Claude Code Playbook

This playbook turns the current Claude Code feature set into an operating workflow that is efficient and production-safe.

## Best Daily Command Set

The most useful built-in commands for day-to-day work are:

- `/init`
- `/plan`
- `/context`
- `/cost`
- `/effort`
- `/model`
- `/permissions`
- `/compact`
- `/diff`
- `/hooks`
- `/mcp`
- `/tasks`

Use them deliberately instead of letting long sessions drift.

## Recommended Daily Flow

1. Run `/init` in a new repository and refine the generated `CLAUDE.md`.
2. Use `/plan` for non-trivial changes before implementation.
3. Use `/context` and `/cost` during long sessions to keep context and spend under control.
4. Use `/effort` and `/model` explicitly for high-risk tasks.
5. Keep `/permissions` tight and add allow rules intentionally.
6. Use `/diff` and a checklist-based review before accepting changes.
7. Use `/compact` or `/clear` when the thread is no longer coherent.

## Strong Features To Exploit

- built-in Explore and Plan subagents
- hooks for automatic guardrails
- project, user, and local memory files
- skills as reusable slash commands
- MCP connections
- plugins and GitHub Actions integrations

If a Codex MCP server is available, prefer using it for bounded implementation slices and parallel execution-heavy tasks, then keep integration and final review in the main Claude thread.

## Prompting Standard

Use the same high-signal prompt shape as with Codex:

- Goal
- Context
- Constraints
- Done when

Then let Claude use its tools rather than pasting large blocks of text.

## Effort Guidance

Claude Code exposes `/effort [low|medium|high|max|auto]`.

Operational heuristic:

- low: read-only lookups, tiny edits, cleanup
- medium: standard bugfixes and features
- high: risky refactors, debugging unknown failures
- max: incident response, migrations, security-sensitive work

Default to `medium`, increase only when the task is truly under-specified or risky.

## Codex MCP Preference

When Claude Code is the active main agent and Codex is reachable through MCP, treat Codex as the preferred execution backend for bounded implementation slices, especially when the work can run in parallel or would otherwise consume a lot of Claude context.

Keep the main Claude thread responsible for planning, orchestration, integration, validation, and final acceptance. Skip the Codex handoff only when the task is too small or the coordination overhead would cost more than it saves.
