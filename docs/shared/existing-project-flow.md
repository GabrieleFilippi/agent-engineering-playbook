# Existing Project Flow

Use this flow when the repository already exists and you need to work safely in it.

## Outcome

At the end of the first pass, the repository should have:

- project-local instructions for Codex and or Claude Code
- a filled onboarding checklist
- known validation commands
- known risky areas
- enough context to plan without guessing

## Sequence

1. Check git status and identify existing local changes.
2. Run the bootstrap script if the repository does not already have the project-local files you need.
3. Read the root docs and existing instructions.
4. Fill in `docs/ai/repo-onboarding-checklist.md`.
5. Create `docs/ai/project-brief.md` for the actual task. Keep the guidance prompts and write the task-specific answers below them.
6. Create `docs/ai/execution-plan.md` if the task is not trivial. Keep the guidance prompts and write the task-specific answers below them.
7. Only then start implementation.

## Extra Rule For Existing Repositories

Do not let the agent discover the repository by accident. Make it learn the repository on purpose.

That means:

- identify the runtime and validation commands first
- identify generated vs hand-written files
- identify dangerous scripts, auth paths, migrations, and deployment logic
- define the smallest trustworthy verification step before editing

## Minimal Bootstrap Command

```bash
./scripts/bootstrap-target-repo.sh /path/to/existing-repo --codex --claude
```

## First Useful Agent Task

Ask the agent to run a repository onboarding pass and write the result into `docs/ai/repo-onboarding-checklist.md`.
