# Claude Code Skills, Subagents, Hooks, And Plugins

## Skills

Claude Code has moved custom commands into skills. A skill can act like a slash command and package workflow instructions for repeated use.

Use `.claude/skills/` for project-local reusable workflows.

Good candidates:

- repository onboarding
- PR review
- deploy checklist
- incident triage
- schema migration planning

## Built-In Skills

Claude Code ships bundled skills such as `/batch`, `/debug`, `/loop`, and `/simplify`. Use those before inventing a custom variant.

## Built-In Subagents

Anthropic currently documents three especially important built-in subagents:

- Explore: fast, read-only, optimized for code search and analysis
- Plan: read-only research agent used in plan mode
- general-purpose: full-capability agent for complex multi-step tasks

Explore is especially useful for cost control because Anthropic documents it as running on Haiku for fast, low-latency codebase exploration.

Claude Code also supports subagent-specific model and effort overrides. Use cheaper models or lower effort for bounded, output-heavy subtasks and clear low-risk implementation slices. Keep the main thread on the session model for integration and final review.

## Hooks

Hooks are one of Claude Code's strongest production features.

Use them for:

- blocking destructive commands
- validating changes after writes
- adding startup context
- triggering post-task checks

Keep hook logic narrow and deterministic. Hooks are guardrails, not a second agent.

## Plugins And Integrations

Use plugins and GitHub Actions only after the local interactive workflow is reliable.

Anthropic currently recommends the official code-review plugin in place of the old `/review` command.

## Cross-Tool Heuristic

If Claude Code is the active main agent and a Codex MCP server is available, one pragmatic pattern is to let Claude delegate bounded execution-heavy tasks to Codex, including parallel slices when ownership is clear.

This can shift verbose coding turns out of the main Claude conversation and may reduce Claude token usage. The server may be local or remote and authenticated, depending on how your environment exposes Codex.

Treat it as a practical interop pattern built from documented Claude MCP support and Codex MCP server support, not as a vendor-documented Claude-only workflow.

In practice, if Codex MCP is available, prefer it for bounded code-writing slices and parallel execution before reaching for more Claude-native general-purpose delegation.

When using this pattern, keep final review, validation, and acceptance in the main Claude thread. Use separate worktrees if Claude and Codex may edit overlapping files.

## Decision Rule

Use this order of preference:

1. built-in skill or built-in subagent
2. project-local skill
3. hook for enforcement
4. plugin or external integration

That keeps the system simple and easier to debug.
