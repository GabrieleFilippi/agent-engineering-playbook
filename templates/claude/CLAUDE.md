# Repository Instructions For Claude Code

## Purpose

Briefly describe the repository's purpose and the primary workflows users rely on.

## Commands

- Install: `...`
- Start: `...`
- Test: `...`
- Lint: `...`
- Typecheck: `...`
- Build: `...`

## Working Rules

- Prefer small, reviewable diffs.
- Preserve established patterns unless the task explicitly asks for change.
- Update or add tests when behavior changes.
- Be cautious around migrations, auth, secrets, billing, and destructive operations.

## Review Standard

Review for correctness, regression risk, safety, and missing validation before marking work complete.

## Memory Hygiene

- keep this file durable and concise
- move task notes into `docs/ai/`
- use deeper docs or `.claude/rules/` for subsystem-specific rules

## Docs Map

- `docs/ai/project-brief.md`
- `docs/ai/execution-plan.md`
- `docs/ai/repo-onboarding-checklist.md`
- `docs/ai/code-review-checklist.md`
