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

## Decision Rule

Use this order of preference:

1. built-in skill or built-in subagent
2. project-local skill
3. hook for enforcement
4. plugin or external integration

That keeps the system simple and easier to debug.
