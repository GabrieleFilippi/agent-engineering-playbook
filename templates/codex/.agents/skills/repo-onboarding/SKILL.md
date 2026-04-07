---
name: repo-onboarding
description: Build a concise technical map of the current repository, including commands, entrypoints, risky areas, validation steps, and files that should be read before editing.
---

# Repo Onboarding

Use this skill when the repository is unfamiliar and you need a fast but reliable technical map before implementation.

## Goals

- identify the main purpose of the repository
- discover install, run, test, lint, typecheck, and build commands
- map entrypoints, major modules, and generated paths
- identify dangerous areas such as migrations, auth, billing, or destructive scripts
- produce a concise onboarding summary in `docs/ai/repo-onboarding-checklist.md` if that file exists

## Workflow

1. Read the root instructions and primary docs first.
2. Inspect the build system and test runner.
3. Find the narrowest commands that validate a small change.
4. Identify the main execution path and risky files.
5. Summarize only the information that will affect future edits.

## Output

Return:

- a short summary of what the repository does
- the commands that matter most
- the highest-risk files or directories
- the next files to read before editing
