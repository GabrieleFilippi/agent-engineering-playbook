# Token, Context, And Memory Strategy

For the more operational version of this topic, read `docs/shared/token-economy-playbook.md` too.

The goal is not to use the maximum context window. The goal is to use the smallest context that still produces a reliable result.

## Memory Layers

Use four layers:

1. Personal defaults: stable preferences that apply across projects.
2. Project memory: architecture, commands, constraints, and review rules.
3. Module-specific memory: deeper rules for a subtree or domain.
4. Task context: the current brief, plan, errors, and diff.

Keep each layer focused. Do not copy the same rule into every layer.

## Context Discipline

- Put durable rules in files and reference them.
- Prefer file paths over pasted source code when the agent can read the files itself.
- Paste logs only when the agent cannot access them directly.
- Fork or reset long branches of work instead of keeping one giant thread per repository.
- Compact only after the key decisions are already written somewhere durable.

## Effort Selection Heuristic

These are operating heuristics, not vendor rules.

| Effort | Use when | Avoid when |
| --- | --- | --- |
| Low | lookups, formatting, tiny edits, straightforward fixes | ambiguous, high-risk, cross-cutting work |
| Medium | normal feature work, standard bugfixes, targeted refactors | large migrations or unclear failures |
| High | multi-file refactors, risky bug hunts, test strategy, design work | trivial edits where latency matters more |
| Max or XHigh | production incidents, security-sensitive changes, migration planning, unclear system behavior | routine changes |

Default to `medium`. Move up only when the task genuinely needs deeper search or reasoning.

## Cost Control

- Use smaller or faster agents for read-only exploration.
- Use the strongest model only on the critical path.
- Split exploratory work from implementation so the main thread stays compact.
- Turn repetitive workflows into skills or hooks instead of restating them.
- Use MCP for volatile external context instead of re-pasting it every session.

## Retrieval Hierarchy

When you need more information, prefer this order:

1. exact repository file or command output
2. grep, full-text, or metadata search
3. structure-aware retrieval such as impact graphs, file skeletons, or context capsules
4. external knowledge vault search
5. vector or semantic search
6. summary or handoff note

The key idea is simple: use the cheapest retrieval method that can still find the right thing.

For code, structure-aware retrieval usually beats plain vector search.

For markdown knowledge bases, metadata plus full-text search should usually come before embeddings.

## External Knowledge Vaults

It is reasonable to keep a separate markdown knowledge vault for:

- cross-project notes
- vendor capability notes
- operating checklists
- personal architecture patterns

If you do this, keep the repository contract in the repository and treat the vault as a secondary memory layer.

For vault tooling such as Obsidian, prefer:

- stable properties or frontmatter
- backlinks and note structure
- CLI or read-only MCP access
- semantic search only when fuzzy recall is a real problem

## Memory Bloat Smells

- `AGENTS.md` or `CLAUDE.md` keeps growing after every task
- prompts repeat the same workflow every day
- the same architecture explanation is pasted into many threads
- context windows fill up before implementation starts
- the agent reads many files but still misses the actual entrypoint

When these show up, rewrite the durable memory instead of adding more transient prompt text.
