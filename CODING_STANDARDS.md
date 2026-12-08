# Coding Standards — jonebet frontend

Levantado em 2026-12-08 · commit 5c1eb8f · modo: evidência
Amostra: 1061 commits (300 subjects read), 0 PRs read (only merge subjects), 28 módulos (43 componentes, 20 utils, 9 composables, 8 páginas, 59 specs).
Como usar: leia antes de editar; diz como uma mudança precisa parecer para passar na revisão. Fronteiras ficam em `docs/agents/architecture.md`, reuso em `docs/agents/reuse.md`.
Precedência: overrides do jone > regras escritas > convenções observadas.

## Overrides do jone

- **Sem corpo em mensagem de commit.** Motivo: corpo é ruído; o porquê pertence ao PR ou ao ticket. Ponteiro: regra global `git-commit-message-project-style`. O histórico discorda: ~10 dos últimos 50 commits carregam corpo de 3–20 linhas; os 10 mais recentes são linha única.
- **Sem comentário em código de produção; arquivo de teste isento.** Motivo: o nome carrega a intenção e comentário envelhece mal. Ponteiro: regra global `jone-no-comments-in-code`. A prática discorda: 42 de 52 arquivos de fonte têm `//` (`app/composables/useModelApi.js:5`).
- **Declaração nova junto do grupo existente, nunca no meio do arquivo.** Motivo: localizar por vizinhança, diff menor. Ponteiro: regra global `jone-no-mid-file-declarations`.

## Regras escritas

- `<script setup>` JS puro: sem TypeScript na fonte e sem etapa de type-check — `AGENTS.md:67`, `docs/agents/workflow.md:146`.
- Sem lodash; substituto nativo em `app/utils/lodashHelpers.js`, com prefixo `_` — `AGENTS.md:30`.
- Componente em camelCase, diretório plano, auto-importado — `AGENTS.md:68-69`.
- Número na tela só por `formatNumber`/`formatPercent`/`formatUnit`; nunca `toLocaleString('pt-BR')` nem `toFixed(2)` — `AGENTS.md:85-90`.
- Tabelas congeladas em `app/utils/enums.js`; nunca string mágica inline — `AGENTS.md:92-93`.
- `safeParse` envolve toda resposta da API; divergência devolve fallback e avisa, nunca lança — `AGENTS.md:101`.
- Commit de uma linha: imperativo simples, ou prefixo convencional em trabalho de dependência/CI — `workflow.md:24-25`.
- Base e alvo são `master`; sem branch `testing` e sem staging; branch nasce de `origin/master` no estilo `feat/<slug>` — `workflow.md:104-106`.
- A branch vai para revisão linear em `master` (`git rebase master`) — `workflow.md:154`.
- Push, PR, merge e deploy são do jone; o agente prepara e pede — `workflow.md:18,156-157`.
- Código e teste só por worker do Orca, um ticket por worker — `workflow.md:113`.
- Nunca fabricar número ou métrica no front: tudo vem da API ou do scanner — `workflow.md:22-23`.
- Revisão em dois eixos, spec e padrões, antes do PR — `workflow.md:149-150`.
- Tracker: um diretório por feature, um arquivo por ticket em `issues/NN-<slug>.md`, status em negrito, ticket concluído mantém o arquivo — `docs/agents/issue-tracker.md`.
- Dev lê a API de produção e o snapshot ao vivo, somente GET; não há backend nem banco local — `workflow.md:19-20`.

## Convenções observadas

- `<script setup>` em todo SFC; TypeScript em 0 de 52 arquivos de fonte — `app/components/metricsCard.vue:1`.
- Props como objeto literal runtime em 34 de 43 componentes; `withDefaults` em 0; emits declarados em 5 — `app/components/DatePicker.vue:44,49`.
- `<template>` antes do `<script>` em 46 de 52 SFCs — `app/components/metricsCard.vue:1`.
- Import explícito de `~/utils` e `~/composables`; APIs do Vue ficam para o auto-import (3 arquivos importam explicitamente) — `app/composables/useModelApi.js:1`.
- Componente ou recebe props (36 de 43) ou chama composable direto (7 de 43); não há outra camada — `app/components/scannerCard.vue:381-383`.
- Sem camada de store: 0 de 52 arquivos tocam Pinia; estado é cache em `useState` (`useModelApi.js:7`), singleton `reactive` de módulo (`useFavorites.js:64`) ou refs de tela na página (`useTradingModels.js:7-14`).
- Todo `useFetch` valida no `onResponse` com `safeParse`: 9 de 9 endpoints — `useModelApi.js:68`; o schema devolve fallback e avisa — `app/utils/schemas.js:69-75`.
- Erro vira ref `*Error`/`*Pending` (try/catch em 7 de 9 composables, 3 relançam) — `useTradingModels.js:12`; o único catch vazio tem justificativa — `scannerCard.vue:418-420`.
- `useFetch` para dado de página, `$fetch` só em refresh manual e long polling — `app/pages/index.vue:170-180` contra `:271`.
- Long polling é laço com `AbortController`, timeout e backoff; `setInterval` em 0 arquivos — `app/pages/scanner.vue:605-655`.
- Export nomeado em utils e composables (100%); `export default` em 0 — `app/utils/formatNumber.js:23`.
- Direção de fronteira: utils importam utils; composables importam utils; componentes e páginas importam ambos; nenhum util importa composable.
- Número só pelos helpers; `toLocaleString` em 0 arquivos; 4 `.toFixed` escapam (ver conflitos) — `app/components/metricsCard.vue:13`.
- Tabelas de enum congeladas: 6 em `app/utils/enums.js:4-60`, reusadas por 3 componentes.
- Tailwind inline; a casca de card `border border-zinc-800 bg-zinc-900` repete 23×, sem componente wrapper — `app/components/metricsCard.vue:2`.
- Spec só em `tests/app/{components,utils,composables,pages}`, nunca colocalizado; basename do spec igual ao do fonte, porque o pre-commit mapeia 1:1 e sem par não roda teste — `.husky/run-affected-tests.sh:18-33`.
- `// @vitest-environment nuxt` por arquivo em 42 de 59 specs; o ambiente global é happy-dom — `tests/app/components/metricsCard.spec.ts:1`.
- `mountSuspended` de `@nuxt/test-utils/runtime` em 32 specs; `mount` cru em 0 — `tests/app/components/betsTableCard.spec.ts:3`.
- Mocks centrais em `app/test.setup.ts` (stack de chart, LineChart, módulo `useModelApi`, `useRoute`, `useRuntimeConfig`); o spec do próprio módulo o restaura com `importOriginal` — `tests/app/composables/useModelApi.spec.ts:8`.
- `mockNuxtImport` em 9 specs; `vi.hoisted` para estado de factory em 8 — `tests/app/pages/fixtures.spec.ts:17`.
- Filho folha é stubado por nome e props para assertar o contrato — `tests/app/pages/fixtures.spec.ts:23-27`.
- Fixture é factory inline com defaults mais spread de override; sem módulo compartilhado — `tests/app/components/scannerCard.spec.ts:59-93`.
- Asserção lê texto e classe com `toContain`, mais `aria-label` e `data-testid` no markup do próprio componente — `tests/app/components/metricsCard.spec.ts`.
- Evento: `trigger` seguido de `emitted()`; filho→pai via `findComponent({ name }).vm.$emit` — `tests/app/pages/fixtures.spec.ts:46`.
- Portal: portal real do Nuxt UI assertado em `document.body` com limpeza no `beforeEach` (`installDrawer.spec.ts:12-25`), ou stub de popover renderizando o slot inline (`teamHistoryPopover.spec.ts:28-31`).
- Tempo: fake timers com `advanceTimersByTimeAsync`/`setSystemTime` e `useRealTimers` no `afterEach` — `tests/app/pages/fixtures.spec.ts:29-33`.
- Nenhum teste toca a rede — `tests/app/pages/fixtures.spec.ts:13-18`, `tests/app/composables/useModelApi.spec.ts:19-30`.
- Zero `.skip`/`.only`/`.todo`/snapshot/retry nos 59 specs; parametrização por `it.each` em 5 arquivos.
- 14 specs abrem com comentário de ticket ("Ticket 21") — `tests/app/utils/formatNumber.spec.ts:5`.
- Prefixo em 274 de 300 subjects, com escopo nomeando o módulo (`fix(scanner):`, `feat(performance):`); média de 62,4 caracteres, 71 acima de 72.
- Branch em kebab-case inglês a partir de `origin/master` (`feat/`, `refactor/`, `bugfix/`, `redesign/`, `feature/`); merge como "Merge pull request #N from johnn1sbo3s/<branch>"; sem número de ticket no subject.

## O que este repositório nunca faz

- TypeScript na fonte (0 de 52 arquivos) e script de type-check.
- Pinia, `defineStore`, `storeToRefs` (0 de 52; o pacote não é dependência e `nuxt.config.ts` não registra).
- `export default` em util ou composable (0).
- lodash (0 dependências); um `_groupBy` local cobre o único caso — `app/utils/lodashHelpers.js:10`.
- `toLocaleString` (0 arquivos).
- `setInterval` para polling (0 arquivos).
- Rota de servidor ou backend local: `server/` só tem tsconfig; sem `plugins/` e sem `middleware/`.
- Spec colocalizado (0); todo spec vive em `tests/`.
- `.skip`, `.only`, `.todo`, snapshot ou retry (0 em 59 specs).
- E2E: nenhuma dependência ou config de Playwright/Cypress; verificação visual é manual no dev.
- Template de PR, CODEOWNERS ou config de label: `.github/` só tem `workflows/ci.yml`.

## Ferramenta já cobre

- Prettier: sem ponto e vírgula, aspas simples, vírgula final, 120 colunas, ordenação de classe Tailwind — `.prettierrc:2-6`. Não é gate de CI; o hook escreve.
- ESLint: indentação 2, máximo 3 atributos por linha, PascalCase no template, linha em branco entre irmãos, comentário HTML proibido — `eslint.config.mjs:17-18,28-31`, `eslint-rules/*.js`.
- Qualquer `-[Npx]` arbitrário em `.vue`/`.ts` sai 1 — `scripts/check-arbitrary-values.cjs:9,87`; roda como `pnpm lint:tailwind app/`.
- lint-staged: `prettier --write` + `eslint --fix` em js/ts/vue, o checador de px em vue/ts — `package.json` (lint-staged).
- pre-commit roda lint-staged e depois os specs mapeados 1:1; sem par, nenhum teste — `.husky/pre-commit:1-2`, `.husky/run-affected-tests.sh:9-38`.
- pre-push roda a suíte Vitest inteira, ~10s — `.husky/pre-push:5`.
- Vitest: happy-dom, include `tests/**/*.spec.ts`, setup `app/test.setup.ts` — `vitest.config.ts:5-7`.
- CI: install congelado → lint + lint:tailwind → test:unit → build, Node 24.11.0 e pnpm 9.15.9 fixos; `pnpm audit --prod` só relatório — `.github/workflows/ci.yml:31-79`.
- Spec-guarda proíbe import profundo de `@nuxtjs/device` — `tests/app/noDeepDeviceImport.spec.ts:23-31`.

## Julgamento

- Rode os quatro gates antes de pedir revisão, não depois de cada edição; o hook cobre o passo local — `workflow.md:139-141`.
- Registre o baseline antes: 59 specs (552 testes em 2026-10-03, segundo `AGENTS.md`). Falha fora do baseline bloqueia entrega, inclusive o flake conhecido do `installDrawer.spec.ts` (poll do aviso 18+, ~1 em 5 execuções).
- `pnpm build` é lento; rode só antes da revisão.
- Suba o dev com `NUXT_PORT=3001 pnpm run dev`; `-- --port` é engolido — `docs/superpowers/plans/2026-08-15-scanner-long-polling-frontend.md:334-337`.
- Não suba o pnpm para resolver lockfile; o Vercel usa o pnpm dele e falha com `ERR_PNPM_LOCKFILE_CONFIG_MISMATCH` — `workflow.md:146-148`.
- Não crie wrapper de card nem quarta convenção de tabela: a casca se repete de propósito e tabela passa por `UTable` em `resultsTablesGrid.vue`, `betsTableCard.vue`, `rankingModels.vue`.
- Parecem reutilizáveis, mas não são: os quatro `scanner*.js`, `preLiveBets.js` e `alertSound.js` servem só scanner/relatório; `accumulationSplit.js` só a performance; `momentumChart.vue` é SVG à mão, não Chart.js.
- Use TDD nas costuras combinadas e copie a forma dos specs existentes — `workflow.md:113-122`.

## Conflitos e questões abertas

- Override do dono contra a prática: 42 de 52 arquivos de fonte têm `//`, português misturado com blocos em inglês (`useModelApi.js:5`, `scanner.vue:594-655`). Código novo segue o dono; arquivo antigo não é varrido sem pedido.
- Override do dono contra o histórico: ~10 dos últimos 50 commits têm corpo de 3–20 linhas; os 10 mais recentes são linha única.
- Override do dono contra a prática: o nome de componente é PascalCase em 3 de 43 (`SegmentedControl.vue`, `DatePicker.vue`, `TradingModelsContent.vue`), contra a regra escrita de camelCase.
- `.toFixed` direto sobrevive em 4 pontos, por exemplo `performanceChartCard.vue:75` (`r2.toFixed(4)`), contra a regra de número só por helper.
- Ordem do SFC: 6 de 52 põem `<script>` antes de `<template>`.
- Auto-import: 3 arquivos importam APIs do Vue explicitamente em vez de deixar para o Nuxt.
- Busca de dado: `AGENTS.md` diz que todo fetch vive em `useModelApi`, mas páginas chamam `$fetch` direto (`index.vue:271`, `fixtures.vue:61`, `scanner.vue:623`).
- Pinia é declarada instalada em `AGENTS.md`, mas está ausente de `package.json` e de `nuxt.config.ts`, e não existe `defineStore`.
- Contagens e versões de `AGENTS.md` estão velhas: 27 componentes contra 43, 9 utils contra 20; declara Nuxt 4.4.7, Vitest 4.1.8, `@nuxt/test-utils` 4.0.3 e happy-dom 20.10.3, enquanto `package.json` tem ~4.6.4, ^4.1.12, ^4.1.0 e ^21.0.4.
- Estilo: existem 8 blocos `<style>`, 4 vazios, com scss misturado a CSS puro num código só de Tailwind.
- Idioma do subject derivou: português com verbo na frente na era antiga (PR #40, "Corrige reatividade"), inglês imperativo para planejamento e docs desde outubro de 2025.
- Política de merge (squash ou merge commit) não está registrada em lugar nenhum; mora na configuração remota.
