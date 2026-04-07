---
name: repo-onboarding
description: Build a concise technical map of the current repository, including commands, entrypoints, risky areas, validation steps, and files that should be read before editing.
---

# Repo Onboarding

Use this skill when the repository is unfamiliar and you need a reliable technical map before making changes.

## Goals

- identify the purpose of the repository
- discover install, run, test, lint, typecheck, and build commands
- map major entrypoints, modules, generated files, and integrations
- identify dangerous areas such as migrations, auth, billing, or destructive scripts
- write or refresh `docs/ai/repo-onboarding-checklist.md` when appropriate

## Workflow

1. Read root instructions and primary project docs.
2. Inspect the build system and validation commands.
3. Map the main runtime flow.
4. Identify the files that matter before editing.
5. Summarize the repository in a compact working note.

## Output

Return:

- what the repository does
- the commands that matter most
- the highest-risk files or directories
- the next files to read before implementation
