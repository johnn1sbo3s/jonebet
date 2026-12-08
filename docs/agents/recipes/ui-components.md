# Receita — tela e componentes

Levantado em 2026-12-08 · commit 5c1eb8f

## Quando usar

Tela nova, componente novo ou mudança visual em card, cabeçalho, tabela ou skeleton.

## Passos

1. Leia `DESIGN.md` para cor, superfície e tipografia, e o `GLOSSARY.md` para nomear o que a tela mostra.
2. Componente novo entra plano em `app/components/`, nome camelCase (`betsTableCard.vue`), sem subpasta.
   O Nuxt auto-importa; não escreva import de componente.
3. Ordem do SFC: `<template>` antes de `<script setup>`; props como objeto literal runtime com
   `default`; não use `withDefaults` nem TypeScript.
4. Estilo só com tokens Tailwind v4; `text-2xs` no lugar de `text-[10px]`. Valor de pixel arbitrário
   reprova no `pnpm lint:tailwind`.
5. A casca de card segue `metricsCard.vue:2` (`border border-zinc-800 bg-zinc-900`, arredondamento
   global). Tabela usa `UTable` no padrão das três telas existentes.
6. Carregamento usa uma das quatro variantes de skeleton; não crie uma quinta sem tarefa que peça.
7. Estado de tela fica na página ou no composable `use*`; componente-folha recebe prop.
8. Verifique no browser: `NUXT_PORT=3001 pnpm run dev`, dispense o aviso 18+, olhe claro e escuro de
   contraste e o mobile.

## Exemplar

`app/components/metricsCard.vue`

## Regras

- `CODING_STANDARDS.md` — sem comentário em código de produção; sem segunda convenção de card ou tabela.
- `docs/agents/reuse.md` — confira a tabela antes de criar qualquer componente.
- `docs/agents/architecture.md` — componente pode usar composable; util não importa composable.
