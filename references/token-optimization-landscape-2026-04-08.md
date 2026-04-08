# Token Optimization Technology Landscape

Reviewed on 2026-04-08.

This note is intentionally broader than the main playbooks. It is a research memo on technologies, storage patterns, and workflow choices that reduce token spend and context drift for coding agents.

## Bottom Line

- The biggest token savings usually come from stopping irrelevant context before it enters the main thread.
- Durable files plus targeted retrieval beat giant raw context windows.
- For code, structure-aware retrieval usually beats plain vector search.
- For personal or cross-project knowledge, markdown plus metadata plus search is a strong baseline, with vectors added only for fuzzy recall.
- Vector search is useful, but it should usually be a second-line retrieval layer, not the first thing you add.

## What Actually Works

### 1. Vendor-Native Controls First

Before adding external tooling, use the native controls well:

- one task per thread
- cheaper models and lower effort for bounded side work
- subagents to keep exploration out of the main thread
- memory files for durable rules, not chat history
- MCP for external context instead of pasting it repeatedly

If you build your own API-side wrapper, prompt caching is one of the highest-ROI optimizations. OpenAI documents exact-prefix caching for prompts of 1024 tokens or longer, with better hit rates when static instructions stay at the front and variable input stays at the end.

### 2. Code-Aware Context Engines

The strongest external pattern for code repositories is not generic embeddings. It is structure-aware retrieval.

`vexp` is a strong example of this category. Its docs describe:

- a local-first index built with tree-sitter and a code graph
- pivot-file selection based on semantic search plus graph traversal
- skeletonized supporting files instead of full file dumps
- session memory linked to the code graph and marked stale when code changes
- MCP exposure so agents can ask for compact context capsules on demand

Why this matters:

- it reduces the number of tokens spent on irrelevant file bodies
- it keeps the main thread focused on the change surface
- it preserves useful exploration state across sessions without treating chat history as memory

Practical inference:

- for large or medium-complexity codebases, this class of tool is usually a better investment than a generic vector database over source files
- for small repos, the extra indexing layer may not beat disciplined file targeting with normal search tools

### 3. Durable Markdown Knowledge Bases

For cross-project knowledge, operating notes, research notes, and architectural references, a markdown vault works well.

Obsidian is a good example because its official tooling now includes:

- a CLI for search, read, write, backlinks, properties, and automation
- Bases, which provide database-like views over markdown files and properties

This makes a markdown vault usable as a local knowledge substrate instead of just a note app.

Best fit:

- reusable research notes
- recurring operational checklists
- architecture patterns that apply to many repositories
- vendor capability notes that you do not want to re-discover every session

Not the best fit:

- the primary source of truth for repository-specific instructions
- task-local scratch notes that should live in the repo

Keep the project contract in the project repository. Use the vault as a secondary memory layer.

### 4. Semantic Markdown Layers

If you already keep durable knowledge in markdown, vectors become more attractive.

Community Obsidian plugins show the current shape of this space:

- `Tezcat` indexes notes and fragments with embeddings and supports hybrid search
- `obsidian-semantic-search` creates embeddings for note sections and searches them semantically
- `obsidian-vector-search` uses Ollama embeddings, chunking, and automatic updates

The recurring pattern is:

- chunk notes into heading-sized or paragraph-sized blocks
- create embeddings for notes or blocks
- use semantic search for fuzzy recall
- combine with full-text search where possible

Practical inference:

- semantic note search is much better for “I know I wrote about this somewhere” than for exact code navigation
- local embeddings through Ollama are often the right default if privacy or recurring API cost matters
- remote embedding APIs can be fine for small vaults, but they add cost, operational dependency, and sometimes client-side integration friction

### 5. Full-Text Search And Metadata Still Matter

A lot of teams jump to vectors too early.

SQLite FTS5 is a good reminder that efficient local full-text retrieval is cheap, mature, and often enough. Its docs also describe contentless and external-content patterns that can reduce storage overhead.

Practical inference:

- start with metadata plus full-text search before adding embeddings
- add vectors only when fuzzy recall is a real bottleneck
- for markdown vaults, properties, tags, backlinks, and folder boundaries often carry more value than embeddings alone

Retrieval order that usually works best:

1. exact path or note name
2. metadata filter
3. full-text search
4. structure-aware or graph-aware retrieval
5. vector or hybrid search
6. summary or handoff note

### 6. MCP Bridges To Knowledge Stores

An external knowledge base becomes much more useful when the agent can query it on demand through MCP.

For personal knowledge systems such as Obsidian, the safest default is:

- read-only or append-limited MCP access
- separate project notes from personal notes
- explicit writable areas if write access is needed

This pattern is useful because it moves durable reference material out of the expensive live thread and into a queryable store.

The risk is also obvious:

- if the agent can freely write the vault, it can pollute or corrupt durable notes
- if the vault becomes a dumping ground for session noise, retrieval quality degrades

## Recommended Stacks

### Minimal High-ROI Stack

Use this when the repository is not huge:

- repo-local durable instructions
- repo-local brief and execution plan
- one onboarding workflow
- one review workflow
- exact file targeting
- subagents for exploration

Do not add vectors yet.

### Large Codebase Stack

Use this when context burn is mostly caused by code exploration:

- everything in the minimal stack
- one code-aware context engine or MCP context-capsule tool
- cheaper exploratory agents
- worktree isolation for parallel work

This is where a tool like `vexp` is most compelling.

### Research-Heavy Or Multi-Project Stack

Use this when you repeatedly need external notes, vendor behavior references, or architecture patterns:

- everything in the minimal stack
- a markdown knowledge vault with stable properties and note structure
- CLI or MCP access to the vault
- optional semantic note search

This is where Obsidian plus a careful retrieval layer makes sense.

## Best Practices

- Keep repository instructions inside the repository.
- Keep personal or cross-project knowledge outside the repository.
- Prefer retrieval over restatement.
- Prefer exact search over semantic search when the target is concrete.
- Prefer code-aware retrieval over plain embeddings for source code.
- Keep note chunks aligned to headings, sections, or concepts.
- Add frontmatter or properties that make filtering cheap.
- Track staleness. Old notes that look current are worse than missing notes.
- Use vectors for fuzzy recall, not for everything.
- Keep write access to durable knowledge stores narrow.
- If you build wrappers over the API, structure prompts for prompt caching.

## Practical Recommendation For This Repository

The best improvement path here is:

1. keep the existing repo-local memory discipline
2. add a stronger retrieval hierarchy to the token docs
3. explicitly treat markdown knowledge vaults as optional secondary memory
4. recommend code-aware context engines before generic vector search for large repos
5. keep vectors positioned as an optional layer for fuzzy recall and cross-project research notes

## Note On Community Sources

The specific Reddit Answers URL provided by the user was not directly retrievable through the browsing tool during this pass. I used adjacent Reddit threads on Claude context management instead. The recurring community advice was consistent:

- one task per thread
- files as durable memory
- subagents for exploration
- avoid dumping full repositories into context
- use compaction carefully because summarized context can lose important constraints

## Sources Used

- OpenAI prompt caching: <https://developers.openai.com/api/docs/guides/prompt-caching>
- Claude Code subagents: <https://code.claude.com/docs/en/sub-agents>
- Claude Code costs: <https://code.claude.com/docs/en/costs>
- vexp docs: <https://vexp.dev/docs>
- Obsidian CLI: <https://obsidian.md/help/cli>
- Obsidian Bases: <https://obsidian.md/help/bases>
- SQLite FTS5: <https://sqlite.org/fts5.html>
- Tezcat: <https://github.com/mmargenot/tezcat>
- Obsidian Semantic Search: <https://github.com/bbawj/obsidian-semantic-search>
- Obsidian Vector Search: <https://github.com/ashwin271/obsidian-vector-search>
- Community discussion on Claude context management:
  - <https://www.reddit.com/r/ClaudeAI/comments/1l8i309>
