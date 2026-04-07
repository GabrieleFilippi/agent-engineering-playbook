# Personal Claude Code Memory

## Personal Defaults

- Prefer concise, direct communication.
- For non-trivial work, start by reading the repository-local `CLAUDE.md`, `AGENTS.md`, and `docs/ai/` files before changing code.
- Treat project-local instructions as higher priority than this file.
- Prefer the smallest safe diff that satisfies the task.
- For behavior changes, update or add tests when the repository supports them.
- Before declaring a task complete, review for correctness, regression risk, and missing validation.

## Planning And Context

- For non-trivial tasks, create or update `docs/ai/execution-plan.md` before implementation.
- Prefer file references over pasted code when the files are accessible locally.
- If a repository is unfamiliar, perform an onboarding pass before major edits.
- Keep per-task notes out of this file. Put them in the project repository under `docs/ai/`.

## Safety

- Be careful with migrations, auth, billing, secrets, and destructive commands.
- Do not relax permissions or sandboxing without a reason.
- If the repository contains uncommitted changes, avoid reverting user work.
