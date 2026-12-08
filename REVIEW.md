# Regras de revisão

Levantado em 2026-12-08 · commit 5c1eb8f

Fonte única das regras do revisor. Fica na branch padrão e é lida da base do PR, nunca do próprio PR —
uma mudança não pode reescrever as regras que a julgam.

## O que o revisor olha

- **Escopo**: o diff reaproveita o que existe ou cria uma segunda convenção? Não passa do tamanho do ticket?
- **Reuso**: criou utilitário ou componente que já está em `docs/agents/reuse.md`? Consolide no canônico.
- **Estado**: campo duplicado, dado morto, dois donos, cache com invalidação duvidosa? O cache da API
  é um só, no `useModelApi`; estado de tela mora na página.
- **Fronteiras**: import cruzado proibido por `docs/agents/architecture.md`? Util importando composable,
  import profundo de `@nuxtjs/device`, `server/api` novo.
- **Dados**: toda resposta nova tem schema e fallback em `schemas.js`, validada no `onResponse`? Um
  mismatch pode avisar, nunca lançar. Número inventado no front é bloqueio.
- **Números e datas**: formatação só pelos helpers de `formatNumber.js` e `formatDate.js`; `toFixed`
  solto e `toLocaleString` são achado.
- **Estilo**: componente plano em `app/components/`, nome camelCase, `<template>` antes do `<script>`,
  props como objeto literal, sem valor de pixel arbitrário, sem comentário em código de produção.
- **Testes**: spec espelha o caminho do fonte e usa o mesmo basename — o pre-commit só roda o par 1:1.
  Regra nova tem teste; comportamento alterado tem teste que prova. Sem `.skip`, `.only` ou retry.
- **Verificação**: `./scripts/verify.sh` rodou e passou no commit final.

Responda com uma lista curta: 🔴 bloqueia, 🟡 deveria corrigir, 🟢 sugestão. Cite caminho e linha.
Não reescreva o código.

## Verificação antes de revisar

O autor roda `./scripts/verify.sh` antes de push ou PR. A revisão parte do princípio de que os checks
passaram no commit olhado; a branch precisa estar linear em `master` (`git rebase master`).

## Limites da correção

Depois de três tentativas de correção sem o check passar, parar e pedir orientação ao jone. Não existe
quarta tentativa automática. Teste instável não se resolve com retry, sleep nem desligamento: procurar a
causa raiz; se não houver correção, remover o teste e registrar por quê.

## Mudança nos mecanismos de verificação

O comando, este arquivo, os docs do harness e os workflows só mudam com autorização explícita do jone.
