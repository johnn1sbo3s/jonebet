# Receita — testes

Levantado em 2026-12-08 · commit 5c1eb8f

## Quando usar

Fixar comportamento em spec novo ou ajustar spec existente.

## Passos

1. O spec espelha o caminho do fonte e usa o mesmo basename: `app/utils/x.js` →
   `tests/app/utils/x.spec.ts`. O pre-commit só encontra o par por esse nome.
2. Se o teste precisa do runtime do Nuxt, a primeira linha é `// @vitest-environment nuxt`; o padrão é
   happy-dom. Util puro pode forçar `node`.
3. Monte com `mountSuspended()` de `@nuxt/test-utils/runtime`; os mocks centrais vivem em
   `app/test.setup.ts` (chart.js, LineChart, o módulo `useModelApi`, `useRoute`, `useRuntimeConfig`).
4. Auto-import mockado vai por `mockNuxtImport`, com estado de factory em `vi.hoisted`. Para testar o
   próprio módulo mockado, reabilite com `importOriginal`.
5. Componente-folha é stubado com nome e props para assertar o contrato; a página testa só a lógica
   que ela possui.
6. Portal do Nuxt UI: asserte em `document.body` e limpe no `beforeEach`; ou stube o popover
   renderizando o slot inline.
7. Fake timers sempre com `useRealTimers()` no `afterEach`; flush de macroturno explícito.
8. Nada de `.skip`, `.only`, retry ou snapshot. Instabilidade se investiga; sem correção, o teste sai
   com o motivo registrado.

## Exemplar

`tests/app/components/scannerCard.spec.ts`

## Regras

- `CODING_STANDARDS.md` — asserção por texto e classe; sem teste que dependa de rede.
- `docs/agents/verification.md` — a suíte inteira é o gate de push; isolamento é por arquivo.
- `docs/agents/architecture.md` — o mock não pode mascarar uma fronteira proibida.
