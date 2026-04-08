# New Project Flow

Use this flow when you are creating a repository from scratch.

## Outcome

At the end of this flow, the repository should have:

- project-local instructions for Codex and or Claude Code
- a project brief
- an execution plan or initial roadmap
- a minimal validation and review workflow
- at least one onboarding or repeated-workflow skill

## Sequence

1. Create the repository and its normal project scaffold.
2. Run the bootstrap script from this playbook into the new repository.
3. Fill in `AGENTS.md` and `CLAUDE.md` with real commands and architecture notes.
4. Fill in `docs/ai/project-brief.md` without deleting the guidance prompts. Put the project-specific answers below each prompt.
5. Fill in `docs/ai/new-project-checklist.md`.
6. Define the smallest trustworthy validation commands.
7. Add one project-local onboarding skill if the repository is likely to be revisited.

## What To Fill Immediately

Before asking an agent to implement non-trivial work, complete at least:

- install, start, test, lint, typecheck, and build commands
- main entrypoints
- generated folders and files
- dangerous areas such as auth, billing, migrations, or destructive scripts
- initial done criteria for the first milestone

## Good First Prompt

Use a short structured brief:

- Goal
- Context
- Constraints
- Done when

Then point the agent at the local files rather than pasting large background text.

## Minimal Bootstrap Command

```bash
./scripts/bootstrap-target-repo.sh /path/to/new-repo --codex --claude
```
