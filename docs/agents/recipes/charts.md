# Receita — gráficos

Levantado em 2026-12-08 · commit 5c1eb8f

## Quando usar

Adicionar ou alterar um gráfico, eixo, tooltip, anotação ou o estilo do gráfico de momentum.

## Passos

1. O chart.js só é carregado por `ensureChartSetup()` (`app/utils/chartSetup.js:11`), uma vez por
   sessão. Nunca importe nem registre chart.js dentro de componente.
2. O componente usa `lineChartComponent()` (`chartSetup.js:49`): async, SSR-safe, com placeholder que
   reserva a caixa e evita CLS.
3. Opções saem de `app/composables/useChartOptions.js`; se a fábrica não cobre o caso, estenda a fábrica
   em vez de montar um objeto de opções gigante no componente.
4. `momentumChart.vue` é SVG desenhado à mão, não Chart.js. Mudança nele segue a regra do espelho do
   ADR 0002, não a API de chart.
5. Registro duplo, plugin registrado duas vezes ou import estático de chart.js quebram o bundle SSR e
   aparecem no `pnpm build`; confira ali antes de pedir revisão.
6. Nos testes, o stack de chart é stubado em `app/test.setup.ts`; asserte dados e opções, não pixels.

## Exemplar

`app/components/performanceChartCard.vue`

## Regras

- `CODING_STANDARDS.md` — registro lazy único; nenhum número fabricado para completar série.
- `docs/agents/architecture.md` — gráfico novo passa por `useChartOptions` + `lineChartComponent`.
- `docs/adr/0002-mirrored-area-follows-the-bar-rule.md` — a área espelha a regra da barra.
