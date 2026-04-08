# Production Planning For Agentic Development

Production-grade work needs more than a coding prompt.

## Minimum Planning Inputs

- problem statement
- affected users or systems
- success criteria
- non-goals
- technical constraints
- verification commands
- rollout and rollback approach
- data and security impact

If any of these are missing, the agent will fill the gap with guesswork.

## Planning Standard

Use the following sequence for any medium or high-risk change:

1. Restate the problem in one paragraph.
2. Enumerate impacted files, services, data paths, and integrations.
3. List risky assumptions and how to validate them.
4. Split implementation into ordered steps with checkpoints.
5. Define tests, lint, type checks, smoke checks, and manual checks.
6. Define rollout, fallback, and observability requirements.

## Done Criteria

A task is not done when code compiles. It is done when:

- the intended behavior exists
- relevant tests pass
- obvious regressions were reviewed
- operational constraints were respected
- docs or runbooks were updated if behavior changed

## Release Gate

Before merge or deployment, verify:

- migrations are reversible or explicitly one-way
- secrets and config changes are documented
- monitoring or logs exist for the changed path
- backward compatibility is acceptable
- rollback does not require ad hoc heroics

## Agent Usage Pattern

Use the main agent for the critical path.

Use secondary agents only for:

- codebase exploration
- targeted research
- narrow implementation slices
- review or test triage

Secondary agents may implement bounded low-risk slices, but the main agent should remain responsible for integration, validation, and final review.

Avoid using multiple agents on the same files unless each runs in a separate worktree or the write scope is clearly partitioned.
