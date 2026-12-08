# Architecture — jonebet frontend

Levantado em 2026-12-08 · commit 5c1eb8f

## Boundaries

- `app/utils/` imports other utils only. Pure functions, no Nuxt runtime, no composable.
- `app/composables/` imports utils. Owns fetching, caching and screen state.
- `app/components/` and `app/pages/` import both. A component may call a composable directly
  (`scannerCard.vue:381-383`); there is no other layer in between.
- `TradingModelsContent.vue:3-6` is the one component that composes child components; the rest are leaves.
- Never deep-import `@nuxtjs/device`; the guard spec `tests/app/noDeepDeviceImport.spec.ts:23-31` fails the build if you do.
- No `server/api` routes: `server/` holds only a tsconfig. Every request goes to the external API
  configured in `runtimeConfig.public.API_URL` (`nuxt.config.ts:89-92`), and the CSP restricts `connect-src`.

## Mapa

| Área | Onde | Responsabilidade | Exemplar |
|---|---|---|---|
| Páginas | `app/pages/` | 8 rotas de arquivo; dona do estado de tela | `app/pages/index.vue:170-180` |
| Componentes | `app/components/` | 43 componentes planos, auto-importados | `app/components/metricsCard.vue` |
| API | `app/composables/useModelApi.js` | 9 endpoints, LRU de 200 no `useState`, `useFetch` + `getCachedData` | `useModelApi.js:44` |
| Estado de tela | `app/composables/use*.js` | refs, derivações e persistência por tela | `useTradingModels.js:7-14` |
| Validação | `app/utils/schemas.js` | schema Zod por endpoint, `safeParse` com fallback | `schemas.js:69-75` |
| Formatação | `app/utils/formatNumber.js`, `formatDate.js`, `timezone.js` | número, data e fuso São Paulo | `formatNumber.js:23-39` |
| Enums | `app/utils/enums.js`, `resolveModelName.js` | tabelas congeladas e nomes de exibição | `enums.js:29,49` |
| Gráficos | `app/utils/chartSetup.js`, `app/composables/useChartOptions.js` | registro lazy único e fábricas de opção | `chartSetup.js:11,49` |
| Scanner | `app/utils/scanner*.js`, `preLiveBets.js`, `filterScannerGames.js` | transformações puras da tela ao vivo | `scannerIncidents.js` |
| Estilo | `app/assets/css/main.css`, `app/app.config.ts` | tokens Tailwind v4 e overrides do NuxtUI | `main.css:4-43` |
| Testes | `tests/app/`, `app/test.setup.ts` | espelho de `app/`, mocks centrais | `vitest.config.ts:4-9` |

## Fluxo

1. A rota monta a página (`app/pages/performance/[[model]].vue:2`).
2. A página ou o composable chama `useFetch` contra `runtimeConfig.public.API_URL`.
3. `onResponse` valida com `safeParse`: divergência devolve o fallback, avisa no console e nunca lança.
4. O cache LRU compartilhado grava a resposta validada; `getCachedData` serve visitas seguintes.
5. Dado computado chega ao componente; o primeiro gráfico chama `ensureChartSetup()`, que registra o
   chart.js uma única vez e de forma lazy.
6. Falha vira ref `*Error` no composable e aparece em `<DataErrorCard>`.

## Onde fica o quê

- Endpoint ou campo novo da API → `app/composables/useModelApi.js` + `app/utils/schemas.js`.
- Número, percentual ou unidade de stake → `app/utils/formatNumber.js`, nunca `toFixed` no componente.
- Data ou fuso → `app/utils/timezone.js` / `formatDate.js`.
- Sigla de mercado ou rótulo → `app/utils/enums.js`; nome de modelo → `resolveModelName.js`.
- Transformação pura nova → `app/utils/<assunto>.js`, com spec em `tests/app/utils/`.
- Tela nova → `app/pages/<nome>.vue` + componentes planos em `app/components/`.
- Gráfico novo → `useChartOptions.js` + `lineChartComponent()`.
- Token visual → `app/assets/css/main.css`; override de componente → `app/app.config.ts`.
