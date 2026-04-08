# Practical Stack Recipes

This document answers a practical question:

What is the smallest setup that actually makes Codex and Claude Code better in daily work?

## Recipe 1: Serious Solo Project

Use this when you are the only maintainer or the team is still informal.

Install:

- personal global memory for Claude Code
- personal global defaults for Codex
- project-local `AGENTS.md`
- project-local `CLAUDE.md`
- `docs/ai/project-brief.md`
- `docs/ai/execution-plan.md`
- `docs/ai/code-review-checklist.md`
- one onboarding skill
- one review skill

Working style:

- one thread per task
- one branch or worktree per non-trivial task
- `medium` effort by default
- use `high` only for risky debugging, migrations, or design-heavy work

Optional additions after the baseline is stable:

- one code-aware context engine for large repositories
- one markdown knowledge vault for cross-project notes
- read-only MCP access to that vault if you repeatedly need it during work

Do not add yet:

- hooks
- plugins
- many MCP servers
- more than 2 to 4 custom skills
- vector search over notes unless full-text and metadata are already failing you

## Recipe 2: Team Repository

Use this when multiple people will touch the same codebase and instruction drift becomes expensive.

Add on top of Recipe 1:

- shared `.claude/settings.json` with deny rules for secrets and sensitive paths
- a repository onboarding checklist filled once and maintained
- a standard review skill and review checklist
- a small set of shared project-local skills
- a source-of-truth rule for where durable instructions live

Optional when the repository or workflow is large enough:

- a code-aware MCP retrieval layer or context capsule tool
- a shared research vault or operational vault outside the repo
- read-only access from the agent to that vault

Recommended source-of-truth rule:

- project behavior in `AGENTS.md` and `CLAUDE.md`
- task behavior in `docs/ai/`
- repeatable workflows in skills
- enforcement in hooks or CI only after the manual workflow proves useful

## Recipe 3: Production-Sensitive Repository

Use this when the repository touches payments, auth, infra, PII, migrations, or safety-critical systems.

Add on top of Recipe 2:

- explicit rollback notes in every non-trivial execution plan
- stricter permission rules
- worktree isolation for parallel agent work
- separate review pass for security-sensitive changes
- CI or GitHub review automation for at least one high-risk review path

Good first automation choices:

- PR review
- security review
- CI failure triage

Good first retrieval upgrades:

- exact metadata over research notes
- full-text or indexed search over markdown
- structure-aware code retrieval before embeddings

## What Usually Fails

The most common mistake is starting with Recipe 3 complexity before Recipe 1 is stable.

Bad sequence:

- add plugins
- add many MCP servers
- add many hooks
- add many commands
- still no reliable `AGENTS.md`, validation commands, or review checklist

Good sequence:

1. durable repo instructions
2. brief and plan templates
3. one onboarding skill
4. one review skill
5. one or two carefully chosen imports or automations
