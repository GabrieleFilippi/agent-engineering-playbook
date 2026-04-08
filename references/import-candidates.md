# Import Candidates

These are not random links. These are the imports or references most likely to save time in a real repository.

Last reviewed: 2026-04-08.

## If You Use Codex

### Import Official Skills First

Source:

- <https://github.com/openai/skills>

Good reasons to import:

- you need a reusable workflow right now
- the official skill already matches 70 percent of what you need
- you want to learn the intended packaging model

Recommended rule:

- import the smallest useful skill, not the whole repository
- pin the provenance in a note
- restart Codex after installation

## If You Use Claude Code

### Inspect Official Hook And Plugin Examples Before Rolling Your Own

Source:

- <https://github.com/anthropics/claude-code>

Best targets:

- `examples/hooks`
- `plugins/`

Recommended rule:

- copy patterns, not whole folders
- keep hook logic narrow and deterministic
- prefer one or two project-local hooks over a complex hook framework at the start

### Consider The Official Security Review Action For High-Risk Repos

Source:

- <https://github.com/anthropics/claude-code-security-review>

Import this when:

- the repository handles auth, billing, infra, or sensitive data
- you want PR review automation that is more security-focused than a generic review bot

## If You Want Cross-Agent Portability

### Adopt AGENTS.md As The Stable Source Of Truth

Source:

- <https://github.com/agentsmd/agents.md>

Why:

- it reduces tool-specific sprawl
- it gives you a portable repository instruction format
- you can keep Codex-first repos from becoming Codex-only repos

Practical approach:

- keep `AGENTS.md` as the durable repository contract
- keep `CLAUDE.md` if Claude Code benefits from it
- keep task state in `docs/ai/`

## If You Want Ready-Made Community Building Blocks

### Cherry-Pick Commands, Do Not Bulk-Import Them

Source:

- <https://github.com/wshobson/commands>

Good use:

- take one command for a repeated workflow such as review, commit prep, or deployment checklist

Bad use:

- importing dozens of commands that nobody on the team actually uses

## Default Import Strategy

If you are unsure, use this order:

1. official docs
2. official repositories with examples
3. open standards
4. community repositories

That sequence keeps the repo useful without becoming a dump of unverified snippets.
