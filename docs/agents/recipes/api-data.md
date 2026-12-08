# Receita — API e dados

Levantado em 2026-12-08 · commit 5c1eb8f

## Quando usar

Endpoint novo, campo novo na resposta, mudança de contrato ou cache da API.

## Passos

1. Declare o schema e o fallback em `app/utils/schemas.js` (`endpointSchemas`), com passthrough para
   campo que o backend ainda não garante.
2. Crie ou estenda o composable em `app/composables/useModelApi.js`: `useFetch` com `key` computada,
   `query` e `default` explícitos.
3. A chave do cache inclui todo parâmetro que muda a resposta; chave fixa faz duas telas trocarem de
   lista no LRU (`useModelApi.js:47-60`).
4. Valide no `onResponse` com `safeParse`: divergência grava o fallback e avisa, nunca lança. Use a
   chave da requisição despachada, não a reativa (`dispatchedKey`).
5. Exponha erro e pendência como refs (`*Error`, `*Pending`); a tela mostra `<DataErrorCard>`.
6. Exiba com `formatNumber`/`formatPercent`/`formatUnit`, datas com `formatDate`, rótulos com
   `enums.js`. Nada de `toFixed` ou `toLocaleString`.
7. Spec do composable reabilita o módulo real com `importOriginal` e stuba o fetch
   (`tests/app/composables/useModelApi.spec.ts:8,19-30`).

## Exemplar

`app/composables/useModelApi.js:44`

## Regras

- `CODING_STANDARDS.md` — toda resposta validada com fallback; nenhum número inventado.
- `docs/agents/architecture.md` — util não importa composable; API só contra `runtimeConfig`.
- `docs/agents/verification.md` — a suíte não toca rede; mock é obrigatório.
