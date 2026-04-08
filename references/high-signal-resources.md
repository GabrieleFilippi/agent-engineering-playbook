# High-Signal Resources

This file is intentionally opinionated.

These are the resources that are more useful than generic documentation because they either:

- show a real implementation pattern
- provide reusable assets
- define an emerging cross-tool standard
- help you import working building blocks instead of inventing everything locally

Last reviewed: 2026-04-08.

## Official And Near-Official

### `openai/skills`

- URL: <https://github.com/openai/skills>
- Why it matters: official Codex skill catalog with installable skills and examples of what a real skill package should look like.
- Best use: install or study a skill before inventing your own structure.

### `agentsmd/agents.md`

- URL: <https://github.com/agentsmd/agents.md>
- Why it matters: the clearest cross-tool standard for repository-level agent instructions.
- Best use: if you want to converge toward one durable instruction file and reduce vendor lock-in.

### `anthropics/claude-code`

- URL: <https://github.com/anthropics/claude-code>
- Why it matters: beyond the docs, the repository exposes real example areas such as `examples/hooks` and plugin structure.
- Best use: inspect structure and examples before building custom hooks or plugins.

### `anthropics/claude-code-security-review`

- URL: <https://github.com/anthropics/claude-code-security-review>
- Why it matters: real production-oriented GitHub Action with prompts, filtering, and evaluation structure for security review.
- Best use: if you want a serious baseline for AI-assisted security review on pull requests.

### `anthropics/claude-plugins-official`

- URL: <https://github.com/anthropics/claude-plugins-official>
- Why it matters: curated plugin directory and reference plugin structure.
- Best use: plugin discovery and understanding the actual packaging model before writing your own plugin.

## Community Resources Worth Cherry-Picking

### `wshobson/commands`

- URL: <https://github.com/wshobson/commands>
- Why it matters: large library of production-style Claude Code commands.
- Best use: cherry-pick one or two commands after review, not a blind full import.
- Caution: community maintained, so review for style, permissions, and assumptions before adoption.

### `jqueryscript/awesome-claude-code`

- URL: <https://github.com/jqueryscript/awesome-claude-code>
- Why it matters: better discovery surface than searching ad hoc when you want tools, integrations, and community experiments.
- Best use: discovery only, then verify each candidate independently.

### `cchooks`

- URL: <https://github.com/GowayLee/cchooks>
- Why it matters: reduces the friction of building Claude Code hooks in Python if shell scripts become too brittle.
- Best use: when you know you need multiple custom hooks and want cleaner implementation ergonomics.

### `numman-ali/n-skills`

- URL: <https://github.com/numman-ali/n-skills>
- Why it matters: cross-agent skill marketplace with Codex and Claude Code install paths.
- Best use: experimentation and cross-tool skill distribution.
- Caution: treat it as a marketplace, not a trust boundary. Review before installation.

### `vexp`

- URL: <https://vexp.dev/docs>
- Why it matters: one of the clearest examples of a local-first, code-aware context engine exposed over MCP instead of a generic vector-only memory layer.
- Best use: large repositories where token burn is dominated by code exploration and repeated file reads.
- Caution: the token-savings claims come from the vendor's own docs, so validate the real gain on your codebase before standardizing on it.

## How To Read This List

If you only use three external resources, use:

1. `openai/skills`
2. `agentsmd/agents.md`
3. `anthropics/claude-code` plus `anthropics/claude-code-security-review` if security review matters

Everything else should be optional and justified by a real workflow.
