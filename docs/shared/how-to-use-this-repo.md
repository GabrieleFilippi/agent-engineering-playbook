# How To Use This Repository

This repository is a central source of truth, not the place where Codex or Claude Code should usually run.

## The Correct Usage Model

Use this repository as your personal or team playbook:

- keep it cloned on every machine where you work
- update it when your standards improve
- use it to bootstrap or refresh real project repositories

The actual runtime instructions for agents should live inside the target project repository.

## What Lives Where

Use the playbook repository for:

- reusable standards
- shared templates
- global personal setup templates
- source references and verified links

Use the target project repository for:

- `AGENTS.md`
- `CLAUDE.md`
- `docs/ai/project-brief.md`
- `docs/ai/execution-plan.md`
- project-local skills, rules, and hooks

## Why This Is Better

This pattern is better than telling the agent each time to read an external folder because:

- the instructions travel with the project
- the project history tracks instruction changes
- the agent can auto-discover project-local instruction files
- you avoid wasting prompt context re-explaining the same workflow

## Recommended Setup Per Machine

1. Clone this repository somewhere stable, for example `~/Work/agent-engineering-playbook`.
2. Optionally install the personal global templates:
   - `~/.claude/CLAUDE.md`
   - `~/.codex/config.toml`
3. Bootstrap each real project repository from this playbook.

## Typical Commands

Install personal global templates:

```bash
./scripts/install-global-templates.sh
```

Bootstrap a real project repository:

```bash
./scripts/bootstrap-target-repo.sh /path/to/project --codex --claude
```

## Practical Rule

Open Codex or Claude Code inside the project repository, not inside this playbook repository, unless you are improving the playbook itself.
