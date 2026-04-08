# Agent Engineering Operating Model

This repository assumes the same high-level workflow for Codex and Claude Code.

## Core Rules

1. Use one task per thread.
2. Use one branch or worktree per substantial task.
3. Keep durable instructions in repo files, not repeated in every prompt.
4. Define explicit validation before code changes begin.
5. Ask the agent to review, test, and verify before accepting a change.
6. Use external tools only when they remove a real manual loop.

## Durable vs Transient Context

Durable context should survive sessions and be safe to commit:

- project rules in `AGENTS.md` and `CLAUDE.md`
- build and test commands
- architecture constraints
- review checklist
- deployment and rollback constraints

Transient context should be task-scoped:

- the current feature brief
- the execution plan
- worklog notes
- open questions and risks
- current diffs and failing commands

If something is repeated across tasks, move it from the prompt into a durable file.

## Recommended Layout Inside A Target Repository

```text
repo/
├─ AGENTS.md
├─ CLAUDE.md
├─ docs/
│  └─ ai/
│     ├─ project-brief.md
│     ├─ execution-plan.md
│     ├─ repo-onboarding-checklist.md
│     ├─ code-review-checklist.md
│     └─ worklog.md
├─ .agents/
│  └─ skills/
├─ .claude/
│  ├─ skills/
│  └─ rules/
└─ .codex/
```

This keeps durable guidance discoverable while leaving task state in a predictable place.

## Default Delivery Flow

1. Create or refresh `docs/ai/project-brief.md`.
   Keep the section guidance in the file and add the task-specific answers below it.
2. Run a repository onboarding pass if the codebase is unfamiliar.
3. Create `docs/ai/execution-plan.md` for any non-trivial task.
   Keep the section guidance in the file and add the task-specific answers below it.
4. Execute in small verified steps.
5. Run tests and checks.
6. Review against `docs/ai/code-review-checklist.md`.
7. Capture key decisions in `docs/ai/worklog.md` when the task spans multiple sessions.

## What Changes By Tool

Use Codex when you want strong repository-local workflows, AGENTS-driven behavior, Codex skills, Codex subagents, or OpenAI-hosted review and automation features.

Use Claude Code when you want stronger built-in command ergonomics for context and cost visibility, hooks, project and user memory layers, built-in Explore and Plan subagents, or Claude plugins.

The shared operating model stays the same. Only the control surface changes.
