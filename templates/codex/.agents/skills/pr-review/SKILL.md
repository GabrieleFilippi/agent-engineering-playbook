---
name: pr-review
description: Review the current diff for correctness, regression risk, missing validation, and operational risk before commit or PR.
---

# PR Review

Use this skill when you want a focused review pass on the current diff or a proposed change.

## Goals

- identify bugs and behavioral regressions
- identify risky assumptions
- identify missing tests or validation
- identify operational or security-sensitive changes that need extra caution

## Workflow

1. Read `docs/ai/code-review-checklist.md` if it exists.
2. Inspect changed files and a small amount of surrounding context.
3. Prioritize findings by severity.
4. Call out missing tests, validation, rollback notes, or docs if relevant.
5. Keep the summary brief if there are no findings.

## Output

Return:

- findings first with file references when possible
- open questions or assumptions
- short summary only after the findings
