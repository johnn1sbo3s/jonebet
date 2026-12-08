# Receita — scanner ao vivo

Levantado em 2026-12-08 · commit 5c1eb8f

## Quando usar

Mudança na tela do scanner, no card de jogo, nos alertas, no snapshot ao vivo ou no polling.

## Passos

1. Leia os termos do scanner no `GLOSSARY.md` antes de nomear qualquer coisa: snapshot, ciclo do
   scanner, idade do dado, bloco de status, largura reservada, offline.
2. Transformação pura vai para `app/utils/scanner*.js`, `preLiveBets.js` ou `filterScannerGames.js`,
   com spec em `tests/app/utils/`. Nada de cálculo no template.
3. Polling fica em `app/pages/scanner.vue:605-655`: `AbortController` com timeout e backoff. Não use
   `setInterval`.
4. O snapshot vem de `scanner.jonebet.xyz/live.json`; a idade é calculada de `generated_at`, não do
   horário local.
5. O bloco de status mantém a largura reservada do pior caso; idade que muda não pode empurrar vizinho.
6. Não invente métrica: campo que falta é esforço cross-repo, com spec no repo que o produz.
7. Verifique no browser: `pnpm run dev`, dispense o aviso 18+ e olhe o card com dado real.

## Exemplar

`app/components/scannerCard.vue`

## Regras

- `CODING_STANDARDS.md` — transformação pura com teste; nenhum número fabricado.
- `docs/agents/architecture.md` — util não importa composable; o cache é um só, no `useModelApi`.
- `docs/agents/reuse.md` — `filterReportGames` é o canônico de busca; `filterScannerGames` já o reusa.
