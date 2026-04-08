# Prompt Recipes That Actually Help

These are short request patterns that tend to produce better work than vague prompts.

## Existing Repo Onboarding

```text
Goal
Build a concise technical map of this repository before making changes.

Context
Read AGENTS.md, CLAUDE.md, README files, package manifests, and the main entrypoints. Write findings into docs/ai/repo-onboarding-checklist.md.

Constraints
Do not edit application code. Prioritize install/start/test/lint/typecheck/build commands, risky areas, generated files, and the smallest trustworthy validation command.

Done when
The onboarding checklist is filled with commands, architecture notes, risky paths, and the next files that should be read before implementation.
```

## Feature Delivery

```text
Goal
Implement <feature> with the smallest safe diff.

Context
Use docs/ai/project-brief.md and docs/ai/execution-plan.md as the task contract. Read the affected files and adjacent tests first.

Constraints
Respect AGENTS.md and CLAUDE.md. Preserve existing patterns unless a change is required. Update tests if behavior changes. Do not broaden scope.

Done when
The feature works, relevant validation passes, and the diff has been reviewed for correctness and regression risk.
```

## PR Or Diff Review

```text
Goal
Review the current diff for bugs, regression risk, missing tests, and operational risk.

Context
Use docs/ai/code-review-checklist.md if present. Inspect changed files and nearby code.

Constraints
Prioritize findings over summary. Keep the focus on correctness and risk, not style.

Done when
You have either listed concrete findings with file references or stated that no findings were found and noted any residual risk.
```

## Migration Or Risky Change

```text
Goal
Produce an execution plan for a risky change without implementing yet.

Context
Map affected services, data paths, rollback options, and validation commands.

Constraints
Do not edit code yet. Surface assumptions and irreversible steps explicitly.

Done when
docs/ai/execution-plan.md includes ordered steps, risks, validation, rollout, and rollback while preserving the local guidance prompts.
```
