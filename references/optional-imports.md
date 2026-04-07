# Optional Imports And External Assets

This repository intentionally does not vendor entire external repositories by default.

## Why

- official repos and docs change quickly
- blindly copying prompts or configs creates stale local truth
- vendor imports should be pinned, audited, and intentional

## Good Import Candidates

- official vendor examples for GitHub review or automation workflows
- skill examples that remove repetitive manual work
- hook examples that enforce safe command policies
- MCP server configs for tools the team already uses

## Import Rules

1. Prefer official vendor or first-party sources.
2. Pin to a tag or commit when importing code.
3. Import the smallest useful subset, not the whole repo.
4. Document what was imported and why.
5. Re-verify on a schedule.

## Suggested Pattern

Use one of these approaches:

- keep only links in this repository and install into target repos on demand
- vendor a pinned snapshot under `vendor/` with a short provenance note
- convert the imported idea into a local skill or checklist rather than copying the full upstream layout

## Practical Starting Point

Start with:

- the template files in this repository
- one onboarding skill
- one review checklist
- one or two MCP integrations

Only then decide whether a larger external import is justified.
