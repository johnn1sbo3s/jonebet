# Verificação — jonebet frontend

Levantado em 2026-12-08 · commit 5c1eb8f

## Comando

`./scripts/verify.sh`

## Ordem

1. `pnpm lint` — ESLint sobre o repo inteiro, incluindo as duas regras locais.
2. `pnpm lint:tailwind` — varre `app/` e falha em qualquer valor de pixel arbitrário.
3. `pnpm test:unit` — Vitest em execução única, happy-dom.
4. `pnpm build` — `nuxt build`, o mesmo que o Vercel roda.

Não existe type-check: a fonte é JavaScript puro. A suíte tem 59 arquivos de spec; o último total
registrado é 552 testes verdes (2026-10-03). O CI roda esta ordem com Node 24.11.0 e pnpm 9.15.9,
instalando com lockfile congelado; o audit de dependências é só relatório.

## Como subir

- `pnpm run dev` na porta 3000. Agente deve usar `NUXT_PORT=3001 pnpm run dev`, porque
  `-- --port` é engolido pelo Nuxt.
- Não há `.env` nem backend local: o dev lê a API real em `api.jonebet.xyz` e o snapshot ao vivo em
  `scanner.jonebet.xyz/live.json`, ambos GET.
- Um aviso 18+ bloqueia a tela até ser dispensado; a dispensa persiste em
  `jonebet:gambling-alert-dismissed`. Em automação, dispense antes de medir a tela.
- O CSP vale também em dev e limita `connect-src` a self, API e scanner.

## Como ler a falha

- `lint`: o ESLint imprime `arquivo:linha:coluna` e o nome da regra; as duas regras locais apontam o
  nó do template.
- `lint:tailwind`: o verificador imprime o arquivo e o valor `-[Npx]` encontrado; troque por um token
  (`text-2xs`, por exemplo).
- `test:unit`: o Vitest lista o spec e o teste; rode `pnpm vitest run tests/app/<área>/<arquivo>.spec.ts`
  para isolar.
- `build`: erro de import SSR, chunk ou componente async aparece com o módulo; o chart.js só pode ser
  carregado por `ensureChartSetup`/`lineChartComponent`.

## Três tentativas

Depois de três tentativas de correção sem o check passar, parar e pedir orientação ao jone.

## Flaky

Teste instável não se resolve com retry, sleep nem desligamento: procurar a causa raiz; se não houver
correção, remover o teste e registrar por quê. Instabilidade conhecida: `installDrawer.spec.ts`
ocasionalmente emite erro de DOM não tratado do poll do aviso 18+, cerca de 1 em 5 execuções, com exit 1.

## Pendências

- Sem e2e: nenhuma dependência ou config de Playwright/Cypress; geometria, animação e o visual real
  são verificados no `pnpm run dev`.
- Sem cobertura: nenhuma ferramenta de coverage configurada.
- Sem type-check: decisão do repo, não lacuna a preencher.
- Prettier não é gate de CI; o hook local formata o que foi staged.
- O baseline de testes não é medido por ferramenta; registre o número ao começar um trabalho e trate
  falha fora dele como bloqueio.

## Mudança nos mecanismos de verificação

O comando, `REVIEW.md` e os docs do harness só mudam com autorização explícita do jone.
