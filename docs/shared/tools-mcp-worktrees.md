# Tools, MCP, Worktrees, And Automation

## When To Add MCP

Add an MCP integration when:

- the needed context lives outside the repository
- the data changes frequently
- the agent needs to act through a tool, not just read prose
- the same workflow should be repeatable across sessions and teammates
- a durable external knowledge base should be queried on demand instead of pasted into chat

Do not add MCP servers just because they exist. Start with one or two that remove a real bottleneck.

## Knowledge Vault Pattern

A markdown knowledge vault can work well as a secondary memory layer when it stores:

- cross-project notes
- research summaries
- vendor behavior notes
- reusable operating checklists

For tools such as Obsidian, the safest default is read-only or append-limited MCP access.

Use metadata and full-text retrieval before adding semantic layers. Add vector search only when fuzzy recall is the real bottleneck.

## Cross-Tool Heuristic

When Claude Code is the active main agent and a Codex MCP server is available, one practical pattern is to let Claude delegate bounded execution-heavy tasks to Codex, including parallel slices when the ownership is clear.

This includes both a locally started Codex MCP server and a remote or authenticated MCP setup when your environment supports it.

Treat this as a practical interop pattern built from documented MCP support on both sides, not as a Claude-only built-in feature. It is often useful for keeping heavy execution out of the main Claude thread; skip it only when the coordination cost outweighs the benefit.

If Claude delegates code-writing work to Codex, keep final integration, validation, and review in the main Claude thread. If both tools may touch overlapping files, isolate them in separate worktrees.

## Worktree Strategy

Use git worktrees when:

- two agents may edit overlapping files
- a long-running task should not pollute your current branch
- you want clean validation in a fresh checkout
- scheduled or background work should stay isolated

Recommended pattern:

1. main worktree for the primary implementation thread
2. one worktree per parallel reviewer or exploratory branch
3. delete worktrees after merge or abandonment

## Skills vs Hooks vs Automation

Use a skill when the workflow is interactive but repeatable.

Use a hook when you need an automatic guardrail or post-action workflow.

Use automation or scheduled tasks only after the manual workflow is already reliable.

## Minimal Toolchain Rule

For each repository, define the smallest useful toolchain first:

- search and read files
- build and test commands
- version control
- one external integration if needed

Everything else is optional until proven useful.
