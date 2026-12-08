# Reuso — jonebet frontend

Levantado em 2026-12-08 · commit 5c1eb8f

## Use antes de criar

| Precisa | Já existe | Onde |
|---|---|---|
| Formatar número, percentual ou unidade de stake | `formatNumber`, `formatPercent`, `formatUnit` | `app/utils/formatNumber.js:23-39` |
| Placeholder de dado ausente | `MISSING_PLACEHOLDER` (`—`) | `app/utils/formatNumber.js:21` |
| Data ou fuso de São Paulo | `SP_TZ`, `yesterdayIso`, `formatDate` | `app/utils/timezone.js:4,8`, `formatDate.js:9` |
| Agrupar, somar, ordenar sem lodash | `_groupBy` e companhia | `app/utils/lodashHelpers.js:10` |
| Nome de exibição de mercado ou modelo | `MARKET_LABELS`, `resolveModelName` | `app/utils/enums.js:29,49`, `resolveModelName.js` |
| Busca e filtro do relatório | `filterReportGames` (canônico) | `app/utils/filterReportGames.js:7,15` |
| Busca e filtro do scanner | `filterScannerGames` (reusa o canônico) | `app/utils/filterScannerGames.js:11` |
| Presets de odd | `oddsPresets` | `app/utils/oddsPresets.js:26,34` |
| Opções de gráfico | fábricas de `useChartOptions` | `app/composables/useChartOptions.js:13,32,69` |
| Registrar chart.js uma vez, lazy e SSR-safe | `ensureChartSetup`, `lineChartComponent` | `app/utils/chartSetup.js:11,49` |
| Cache de resposta da API | LRU compartilhado de `useModelApi` | `app/composables/useModelApi.js:7-36` |
| Persistir favorito no browser | `useFavorites` (singleton `reactive`) | `app/composables/useFavorites.js:64` |
| Erro de dados na tela | `<DataErrorCard>` | `app/components/dataErrorCard.vue` |
| Cabeçalho de página | `<PageHeader>` | `app/components/pageHeader.vue` |
| Controle segmentado | `<SegmentedControl>` | `app/components/SegmentedControl.vue` |
| Seletor de data | `<DatePicker>` | `app/components/DatePicker.vue` |
| Tabela | `UTable` no padrão de três telas | `resultsTablesGrid.vue:12`, `betsTableCard.vue:10`, `rankingModels.vue:36` |
| Popover de histórico | `<TeamHistoryPopover>` | `app/components/teamHistoryPopover.vue` |
| Skeleton de carregamento | quatro variantes existentes | `scannerSkeleton`, `fixturesListSkeleton`, `performancePageSkeleton`, `tradingModelsSkeleton` |
| Alerta sonoro | `alertSound` | `app/utils/alertSound.js` |
| Instalação PWA | `usePwaInstall`, `InstallButton`, `InstallDrawer` | `app/composables/usePwaInstall.js` |

## Não crie de novo

- Lodash: zero dependências; o substituto é `lodashHelpers.js`.
- Segunda convenção de tabela: já são três `UTable`; mudança de tabela vai nelas.
- Segundo registro de chart.js: só `ensureChartSetup` registra, nunca no componente.
- Quarta casca de card: `border border-zinc-800 bg-zinc-900` repete em 23 componentes, com o
  arredondamento global em `app.config.ts`; siga `metricsCard.vue:2` em vez de inventar outra.
- Formatação inline: `toFixed` solto sobrevive em três pontos legados
  (`performanceChartCard.vue:75`, `currentBlockMetricsCard.vue:31`, `scanner.js:329`); não acrescente um quarto.

## Fora do reuso

- `app/utils/scanner*.js` (quatro arquivos), `preLiveBets.js` e `alertSound.js` são do scanner e do
  relatório de amanhã; não servem a outra tela.
- `app/utils/accumulationSplit.js:16` é só da performance.
- `momentumChart.vue` é SVG desenhado à mão, não Chart.js; `useChartOptions` atende três componentes.
- As quatro variantes de skeleton são específicas da tela que copiam; não viram um componente genérico
  sem uma tarefa que peça isso.
