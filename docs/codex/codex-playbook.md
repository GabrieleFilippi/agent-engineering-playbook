# Codex Playbook

This playbook follows current OpenAI Codex guidance and turns it into a practical operating system for daily work.

## Best Starting Prompt

OpenAI recommends prompting Codex with four things:

- Goal
- Context
- Constraints
- Done when

Use that structure for every non-trivial task.

## Recommended Daily Flow

1. Run `/init` in a new repository to scaffold `AGENTS.md`.
2. Keep `AGENTS.md` short, stable, and repo-specific.
3. Add file references in the prompt instead of pasting code.
4. Keep sandbox and approval settings tight by default.
5. Ask Codex to write tests, run checks, and review the diff before you accept changes.
6. Use `/review` for explicit review passes.
7. Use `/fork` when work branches and `/compact` only after key decisions are already captured.

## Where To Put What

- prompt: task-specific request
- `AGENTS.md`: stable repository rules
- `.codex/config.toml`: repository-specific Codex configuration
- `.agents/skills/`: reusable team workflows
- automation: recurring background tasks after the manual workflow is reliable

## Working Style

- one thread per coherent unit of work
- one worktree per concurrent implementation stream
- subagents for bounded side work such as exploration, tests, or triage
- no giant root-level instruction file full of transient notes

## Validation Standard

Tell Codex exactly which commands define success:

- test command
- lint or typecheck command
- any smoke or build command
- any review checklist it should apply

If the repository has a `code_review.md` or similar checklist, reference it from `AGENTS.md`.

## Model And Effort Guidance

Check the latest model pages before pinning a default. At the time this repository was verified, OpenAI listed `gpt-5.3-codex` as the latest Codex-optimized model and `gpt-5.4` plus `gpt-5.4-mini` as the latest frontier GPT-5 options for coding and subagent-heavy workflows.

Operational heuristic:

- low: local code search, tiny edits, simple transforms
- medium: normal delivery work
- high: risky refactors, bug hunts, design-heavy work
- xhigh: migration planning, incidents, security-sensitive work
