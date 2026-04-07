# Tools, MCP, Worktrees, And Automation

## When To Add MCP

Add an MCP integration when:

- the needed context lives outside the repository
- the data changes frequently
- the agent needs to act through a tool, not just read prose
- the same workflow should be repeatable across sessions and teammates

Do not add MCP servers just because they exist. Start with one or two that remove a real bottleneck.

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
