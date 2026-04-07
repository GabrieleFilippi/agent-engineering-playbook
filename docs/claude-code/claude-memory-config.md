# Claude Code Memory And Context Layout

## Memory Hierarchy

Anthropic currently documents four memory layers:

- enterprise policy
- project memory in `./CLAUDE.md`
- user memory in `~/.claude/CLAUDE.md`
- local project memory in `./CLAUDE.local.md`

Use the lowest scope that solves the problem.

## Recommended Split

Put shared project rules in `CLAUDE.md`:

- architecture constraints
- build and test commands
- review expectations
- important paths and generated files
- deployment or migration caveats

Put personal workflow preferences in `~/.claude/CLAUDE.md`.

Put machine-local or uncommitted notes in `CLAUDE.local.md`, but never secrets that should not exist in plaintext.

## Keep CLAUDE.md Lean

Treat `CLAUDE.md` as a project contract, not a scratchpad.

Good content:

- stable conventions
- durable commands
- links to deeper docs
- short summaries of critical architecture

Bad content:

- repeated ticket notes
- long logs
- temporary debugging transcripts
- duplicated documentation that already lives elsewhere

## Module-Specific Guidance

When one subsystem needs extra rules, put them in dedicated docs or `.claude/rules/*.md` files instead of bloating the root memory file.

This keeps the default context lighter and makes lazy loading more effective.
