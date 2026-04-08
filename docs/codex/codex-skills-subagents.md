# Codex Skills, Subagents, And Automations

## Use The Right Primitive

| Primitive | Best for |
| --- | --- |
| Prompt | a one-off task |
| `AGENTS.md` | durable repo rules |
| Skill | repeatable interactive workflow |
| Subagent | bounded side work or parallel decomposition |
| Automation | scheduled repeatable work |

## Skill Design Rules

OpenAI guidance for Codex skills is clear:

- keep each skill scoped to one job
- start with 2 to 3 concrete use cases
- define clear inputs and outputs
- write a description that says what the skill does and when to use it
- include scripts or extra assets only when they improve reliability

Use repository-local shared skills in `.agents/skills/`.

## Good Skill Candidates

- repository onboarding
- incident triage
- PR review against a checklist
- release note drafting
- migration planning
- standard debugging flows

## Subagent Rules

Use subagents for work that is concrete, self-contained, and helpful in parallel:

- file discovery
- narrow investigation
- test failure analysis
- diff review

Keep the critical path in the main thread. Do not hand off urgent blocking work and then sit idle waiting for it.

For bounded implementation slices, prefer custom agents with explicit ownership and, when appropriate, lighter `model` or `model_reasoning_effort` settings than the main thread.

## Cost Pattern

Use fast or small models for read-only side work and tightly scoped code-writing tasks when the requirements and validation are already clear.

Save the strongest model and higher effort for the main thread, ambiguous work, integration, and final review.

If a smaller subagent writes code, have the main thread review the diff before accepting it.

This is especially effective when one agent explores the repository while another handles implementation in a separate worktree.

## Automation Rules

OpenAI's guidance is to stabilize the manual workflow first, then automate it.

Strong candidates for automation:

- PR review
- CI failure triage
- release-note drafting
- weekly bug scans
- commit or standup summaries
