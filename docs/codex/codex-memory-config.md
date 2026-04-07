# Codex Memory And Configuration

## Configuration Layers

Current OpenAI guidance separates Codex configuration into:

- personal defaults in `~/.codex/config.toml`
- repository-specific behavior in `.codex/config.toml`
- persistent instructions in `AGENTS.md`
- reusable workflows in skills

Use command-line overrides only for one-off situations.

## AGENTS.md Strategy

Use `AGENTS.md` for durable repository behavior only:

- build and test commands
- architecture constraints
- code review expectations
- safety boundaries
- style rules that matter for correctness or maintenance

Avoid putting the following in `AGENTS.md`:

- ticket-specific acceptance criteria
- temporary debugging notes
- long copied documentation
- ad hoc reminders that belong in a worklog

## Recommended Split

Use the root `AGENTS.md` for repository-wide defaults.

If one subtree has special rules, document them in a more specific local file or in a dedicated doc that the root file references. The root file should point to deeper docs instead of repeating them.

## Keep Context Cheap

- keep root instructions concise
- link to deeper docs rather than embedding everything
- reference a review checklist rather than pasting it into every task
- move repeated workflows into skills

## Approval And Sandbox

OpenAI recommends starting with default permissions and loosening them only for trusted repositories or proven workflows.

Treat approval policy and sandbox mode as production controls, not convenience toggles.
