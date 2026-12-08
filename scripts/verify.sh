#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${0}")/.."

step() { printf '\n==> %s\n' "${1}"; }

step 'lint'
pnpm lint

step 'tailwind arbitrary values'
pnpm lint:tailwind

step 'tests'
pnpm test:unit

step 'build'
pnpm build
