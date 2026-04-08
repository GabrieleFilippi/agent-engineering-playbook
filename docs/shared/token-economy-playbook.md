# Token Economy Playbook

This is the practical version of token management.

The objective is not to minimize tokens at all costs. The objective is to spend tokens where they improve outcome quality and avoid spending them where they only create noise.

## The Core Rule

Spend tokens on:

- repository discovery that removes wrong assumptions
- planning that reduces rework
- implementation on the real critical path
- final review of risky changes

Do not spend tokens on:

- restating durable instructions every session
- pasting large files the agent can read directly
- keeping unrelated tasks in one thread
- repeatedly explaining the same architecture
- asking for long prose when you really want a patch, a plan, or a review

## The Four Biggest Levers

If you only optimize four things, optimize these:

1. Keep durable context in files, not prompts.
2. Split discovery from implementation.
3. Use smaller or faster agents for read-only work and bounded low-risk implementation slices.
4. Reset or fork threads before they become a mixed archive of unrelated work.

## Context Budget By Task Type

Use this as a rough operating budget for how much context to load, not as a strict token count.

### Tiny Change

Examples:

- rename
- formatting fix
- one-line bugfix
- simple config change

Load:

- the changed file
- nearby tests if present
- the exact validation command

Avoid:

- full architecture docs
- broad repository scans
- `high` effort

### Normal Feature Or Bugfix

Examples:

- one module feature
- one service bugfix
- moderate refactor with known boundaries

Load:

- task brief
- execution plan if non-trivial
- affected files
- adjacent tests
- one architecture note if it changes the implementation

Avoid:

- reading the full repository tree
- loading unrelated docs
- pasting logs that the agent can read itself

### Risky Or Ambiguous Change

Examples:

- cross-cutting refactor
- flaky bug hunt
- migration plan
- incident follow-up

Load:

- task brief
- execution plan
- affected modules
- key entrypoints
- failing logs or exact commands
- rollback constraints

Use:

- `high` effort
- one exploratory subagent or thread
- one main implementation thread

### Incident Or Security-Sensitive Work

Load only what is necessary for the live decision.

Avoid broad exploration while the incident is active. Prefer:

- facts
- current failing path
- rollback path
- verification commands

This is one of the few situations where spending more tokens on careful reasoning is usually worth it.

## What To Put In Context First

Use this order:

1. task goal
2. done criteria
3. constraints
4. exact files
5. exact commands
6. only then deeper docs or architecture notes

This order matters because many bad sessions front-load low-value background and hide the actual task contract.

## What Should Usually Live In Files Instead

Move these out of prompts and into repository files:

- build, test, lint, typecheck, and build commands
- architecture rules
- review checklist
- dangerous paths
- deployment and rollback notes
- repeated onboarding knowledge

Prompt text should shrink as repository memory improves.

## Reading Strategy

The fastest way to waste tokens is to read too much too early.

Recommended sequence:

1. root instructions and README
2. package manifests or build files
3. exact entrypoints
4. exact files likely to change
5. adjacent tests
6. only then broader exploration if still needed

Bad sequence:

1. recursively reading large directories
2. reading every doc
3. reading many files before identifying the real entrypoint

## Retrieval Beats Raw Context

Do not treat the context window as your primary retrieval system.

Prefer this order:

1. exact file or note reference
2. grep, full-text, or metadata search
3. structure-aware retrieval such as impact graphs, skeletons, or context capsules
4. vector or hybrid search
5. summaries

For code repositories, structure-aware retrieval usually gives better signal per token than generic embeddings.

For markdown note systems, metadata and full-text search should usually come before vector search.

## Thread Management

Use a new thread when:

- the task changes substantially
- the current thread has too much stale context
- you are switching from implementation to a separate investigation
- the old conversation is full of abandoned ideas

Use a fork when:

- the same context is still useful
- you want to explore an alternate solution
- you want a clean review or plan branch

Use compact only when:

- key decisions are already written to files
- the current thread is still about the same task

Do not use compact as a substitute for writing durable notes.

## Effort And Token Spend

Higher effort is not the same as better work.

Use this heuristic:

- `low`: trivial edits, formatting, direct transforms, quick lookups
- `medium`: default for most real work
- `high`: unknown failures, cross-file reasoning, migration planning, risky refactors
- `max` or `xhigh`: incidents, security-sensitive design, or when being wrong is much more expensive than latency

If the task is small but you set high effort, you are often paying for extra internal search with little gain.

## Model Routing Heuristic

Use a fast or cheaper model for:

- repository exploration
- file discovery
- summarizing logs
- writing first-pass checklists
- bounded implementation slices with clear specs, ownership, and validation

Use the strongest model for:

- the main implementation path when the task is ambiguous or high-risk
- ambiguous debugging
- risky design choices
- integration of delegated code changes
- final review on high-risk changes

The mistake is using the strongest model for everything or the weakest model on the critical path.

If a smaller or cheaper agent writes code, the main agent should still review the diff, run or confirm validation, and decide whether the change is safe to keep.

## Multi-Agent Cost Pattern

The cheapest effective pattern is usually:

1. one small or fast agent explores or implements a bounded slice
2. one strong main agent integrates and reviews
3. one additional fast reviewer checks the result only when the risk justifies it

The expensive bad pattern is:

- many strong agents reading the same files
- multiple agents blocked on the same question
- parallel edits on the same files without clear ownership

## Logs, Diffs, And Outputs

Prefer:

- exact failing commands
- short log excerpts around the error
- diff-focused review requests

Avoid:

- huge terminal dumps
- full CI logs unless the failure location is unknown
- asking for narrative summaries when a targeted diagnosis is enough

## Output Control

If you want to save tokens, ask for the output shape you actually need.

Good requests:

- "give me a 5-step plan"
- "list findings only"
- "patch the file"
- "summarize the risk in one paragraph"

Bad requests:

- "explain everything"
- "give me every possible option"
- "write a long detailed analysis" when implementation is the goal

## If You Build Your Own Wrapper

If you are building an API-side coding wrapper or orchestration tool, structure prompts for cacheability:

- put stable instructions first
- keep examples stable
- append variable task data near the end
- reuse consistent cache keys when the platform supports them

This is one of the few optimizations that can cut both latency and token cost without changing the task itself.

## Phase Budgeting

For a normal non-trivial task, a healthy split often looks like this:

- discovery: 15 to 25 percent
- planning: 10 to 20 percent
- implementation: 40 to 55 percent
- verification and review: 15 to 25 percent

If discovery keeps growing, the repository lacks durable memory or the task is under-specified.

If implementation dominates with little review, regression risk is rising.

## Smells That You Are Burning Tokens Poorly

- the agent keeps asking the same repository questions
- you re-explain the repo in many sessions
- long prompts produce vague output
- compaction happens before decisions are stored anywhere durable
- the thread contains multiple unrelated tasks
- you are using `high` or `max` for routine work
- several agents are reading the same files with no partitioning

## Better Defaults

For most repositories, use this default:

- one short durable instruction file
- one brief
- one execution plan for non-trivial work
- one onboarding skill
- one review skill
- medium effort
- one strong main agent
- optional small exploratory side agent

That baseline is cheap enough for daily work and strong enough for production-minded delivery.
