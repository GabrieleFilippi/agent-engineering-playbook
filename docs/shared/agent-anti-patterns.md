# Agent Anti-Patterns

These are the habits that usually make coding agents slower, more expensive, and less reliable.

## Context Anti-Patterns

- keeping one giant thread for an entire repository
- pasting large files when the agent can read them directly
- storing ticket-specific notes in `AGENTS.md` or `CLAUDE.md`
- using memory files as a scratchpad
- compacting before durable decisions were written anywhere

## Planning Anti-Patterns

- starting implementation before validation commands are known
- skipping an onboarding pass in an unfamiliar repository
- asking for a refactor without constraints or done criteria
- letting multiple agents edit the same files without worktrees

## Tooling Anti-Patterns

- adding hooks before the underlying workflow is understood
- installing many skills or command packs and using none of them consistently
- enabling broad permissions as a convenience default
- using `max` or `xhigh` effort for routine edits
- adding MCP servers with no repeated workflow attached

## Repository Anti-Patterns

- keeping the real rules only in a separate personal notes repository
- not versioning project-local instructions with the project itself
- having no review checklist for agent-produced changes
- treating generated files and hand-written files the same

## Reference Anti-Patterns

- trusting community snippets more than vendor docs for volatile behavior
- trusting vendor docs alone for practical workflow design
- importing a full external repo when only one skill or one workflow is needed

## Better Default

The best baseline is:

- short durable repo instructions
- explicit validation commands
- one onboarding workflow
- one review workflow
- small context
- tight permissions
- imports only when they remove a real manual loop
