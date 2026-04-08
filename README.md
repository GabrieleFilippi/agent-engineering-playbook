# Agent Engineering Playbook

Repository per standardizzare come usare al meglio Codex e Claude Code sia su progetti nuovi sia su repository esistenti.

Le guide e i template sono scritti principalmente in inglese per essere riutilizzabili direttamente come istruzioni per gli agenti. Le fonti online sono state ricontrollate il 2026-04-07.

## Goals

- creare un modo consistente di pianificare, eseguire, verificare e rilasciare lavoro assistito da agenti
- separare memoria durevole, memoria di progetto e contesto temporaneo di task
- ridurre sprechi di token e di contesto
- usare bene skill, subagent, worktrees, permessi, review e automazioni
- mantenere una base verificabile con fonti ufficiali

## Structure

- [`docs/shared/`](./docs/shared/) contiene il modello operativo comune
- [`docs/codex/`](./docs/codex/) contiene i playbook specifici per Codex
- [`docs/claude-code/`](./docs/claude-code/) contiene i playbook specifici per Claude Code
- [`templates/`](./templates/) contiene file pronti da copiare in repo target
- [`scripts/bootstrap-target-repo.sh`](./scripts/bootstrap-target-repo.sh) inizializza un progetto con i template
- [`scripts/install-global-templates.sh`](./scripts/install-global-templates.sh) installa i template globali personali
- [`references/`](./references/) contiene fonti ufficiali e note su import opzionali

## How To Use This Repo

Questa repo va usata come repository madre di standard e template.

Non e il posto da cui chiedere ogni volta a Codex o Claude Code di leggere regole remote. Il flusso corretto e:

1. clonare questa repo su ogni macchina
2. installare opzionalmente i template globali personali
3. fare bootstrap dei singoli progetti reali
4. aprire Codex o Claude Code dentro il progetto reale

Le istruzioni effettive che gli agenti devono seguire durante il lavoro dovrebbero vivere nel progetto target:

- `AGENTS.md`
- `CLAUDE.md`
- `docs/ai/*`
- skill, regole e hook locali al progetto

Approfondimento: [`docs/shared/how-to-use-this-repo.md`](./docs/shared/how-to-use-this-repo.md)

## What Is Actually Useful Here

Se vuoi il materiale piu operativo e meno derivato dalla documentazione, parti da:

- [`references/high-signal-resources.md`](./references/high-signal-resources.md)
- [`references/import-candidates.md`](./references/import-candidates.md)
- [`docs/shared/token-economy-playbook.md`](./docs/shared/token-economy-playbook.md)
- [`docs/shared/practical-stack-recipes.md`](./docs/shared/practical-stack-recipes.md)
- [`docs/shared/agent-anti-patterns.md`](./docs/shared/agent-anti-patterns.md)
- [`docs/shared/prompt-recipes.md`](./docs/shared/prompt-recipes.md)

Questi file raccolgono:

- repo e standard esterni che vale davvero la pena leggere o importare
- regole pratiche su come spendere bene token, contesto, effort e thread
- una gerarchia chiara tra docs ufficiali, repo ufficiali con esempi, standard aperti e community tools
- stack recipes pratiche per solo project, team repo e repo production-sensitive
- pattern che fanno sprecare token e peggiorano gli agenti
- prompt corti ma ad alto rendimento per onboarding, delivery e review

## Quick Start

1. Leggi [`docs/shared/operating-model.md`](./docs/shared/operating-model.md).
2. Installa, se vuoi, il setup globale personale:

```bash
./scripts/install-global-templates.sh
```

3. Leggi il playbook del tool che vuoi usare:
   - [`docs/codex/codex-playbook.md`](./docs/codex/codex-playbook.md)
   - [`docs/claude-code/claude-playbook.md`](./docs/claude-code/claude-playbook.md)
4. Bootstrap di un repo nuovo o esistente:

```bash
./scripts/bootstrap-target-repo.sh /path/to/target-repo --codex --claude
```

5. Nel repo target, compila almeno:
   - `AGENTS.md` se usi Codex
   - `CLAUDE.md` se usi Claude Code
   - `docs/ai/project-brief.md`
   - `docs/ai/execution-plan.md`
   - `docs/ai/new-project-checklist.md` per repo nuovi
   - `docs/ai/repo-onboarding-checklist.md` per repo esistenti
   - skill `repo-onboarding`
   - skill `pr-review`

## Global Setup

Per preferenze personali cross-project usa:

- `~/.claude/CLAUDE.md`
- `~/.codex/config.toml`

Template pronti:

- [`templates/global/claude/CLAUDE.md`](./templates/global/claude/CLAUDE.md)
- [`templates/global/codex/config.toml`](./templates/global/codex/config.toml)

Guida: [`docs/shared/personal-global-setup.md`](./docs/shared/personal-global-setup.md)

## Working Flows

- Nuovo progetto: [`docs/shared/new-project-flow.md`](./docs/shared/new-project-flow.md)
- Repo esistente: [`docs/shared/existing-project-flow.md`](./docs/shared/existing-project-flow.md)
- Onboarding repo esistente: [`docs/shared/existing-repo-onboarding.md`](./docs/shared/existing-repo-onboarding.md)
- Token economy: [`docs/shared/token-economy-playbook.md`](./docs/shared/token-economy-playbook.md)
- Stack recipes pratiche: [`docs/shared/practical-stack-recipes.md`](./docs/shared/practical-stack-recipes.md)
- Anti-patterns: [`docs/shared/agent-anti-patterns.md`](./docs/shared/agent-anti-patterns.md)
- Prompt recipes: [`docs/shared/prompt-recipes.md`](./docs/shared/prompt-recipes.md)

## Recommended Use

- Usa un thread e un branch o worktree per ogni task coerente.
- Tieni le regole durevoli nei file di repo, non in prompt lunghi ripetuti.
- Trasforma i workflow ripetibili in skill.
- Usa subagent solo per lavoro ben delimitato e non per delega generica.
- Non allargare sandbox, permessi o integrazioni finche non servono davvero.

## Verified Sources

- [`references/current-landscape-2026-04-07.md`](./references/current-landscape-2026-04-07.md)
- [`references/official-sources.md`](./references/official-sources.md)
- [`references/optional-imports.md`](./references/optional-imports.md)
- [`references/high-signal-resources.md`](./references/high-signal-resources.md)
- [`references/import-candidates.md`](./references/import-candidates.md)
