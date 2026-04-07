# Existing Repository Onboarding

Use this process before making the first non-trivial change in an unfamiliar repository.

## Outcome

By the end of onboarding, the agent should know:

- the purpose of the repository
- how to install and run it
- how to test and validate it
- what the important entrypoints are
- what files are risky or sensitive
- what constraints must not be violated

## Onboarding Sequence

1. Read root instructions first:
   - `README*`
   - `AGENTS.md`
   - `CLAUDE.md`
   - project docs and architecture notes
2. Inspect repository status:
   - current branch
   - dirty files
   - generated artifacts
3. Discover the runtime and build system:
   - package manager
   - task runner
   - test runner
   - deployment entrypoints
4. Map the main execution flow:
   - app entrypoints
   - service boundaries
   - data stores
   - external integrations
5. Capture validation commands and risky areas in `docs/ai/repo-onboarding-checklist.md`.

## High-Signal Questions

- Which command starts the app locally?
- Which command is the smallest trustworthy validation?
- Which directories are hand-written and which are generated?
- Which tests are fast enough to run per change?
- Which files are dangerous to edit without extra care?
- Which conventions matter more than style, such as migrations or API contracts?

## Anti-Patterns

- starting with implementation before the build and test commands are known
- assuming the repository is clean
- reading huge trees without narrowing to entrypoints
- letting the agent infer architecture from filenames alone
- pasting terminal output into prompts when the file or command can be referenced directly
