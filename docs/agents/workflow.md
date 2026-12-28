# Project workflow (for agents)

This is the path every agent follows in this repository. It does not depend on a human typing a
command: the agent reads this file and runs the steps. Whoever orchestrates passes this guide in the
briefing of every worker.

For agents, this guide is the path. The jone can drive the flow by hand whenever he wants; the agent
does not wait for him to type anything.

## General rules

- Planning belongs to the orchestrator; code, tests, prototypes and the environment belong to workers.
- Planning artefacts live in `.scratch/<slug>/` in this repo. This project versions its planning:
  `.scratch/`, `GLOSSARY.md`, `docs/adr/` and `docs/agents/` are tracked and committed with the work
  they describe, in their own commits.
- Nobody approves a step alone: the go-ahead is the jone's, in the conversation. The agent runs the
  step after the yes.
- Push, PR and merge are the jone's; the agent prepares and asks.
- There is no local backend and no local database. Dev reads the real API at `api.jonebet.xyz` and the
  live snapshot at `scanner.jonebet.xyz/live.json`, both GET-only. A change that needs a new API field
  is a cross-repo effort: the spec lives once, in the repo that owns it.
- Every number on screen is computed by the API or the scanner. This dashboard computes no pick and
  no metric of its own; never fabricate one in the frontend to make a screen look complete.
- Commit messages are one subject line with no body, matching the log: plain imperative, or a
  conventional prefix (`fix(deps):`, `chore:`) when the change is dependency or CI work.

## Project harness

The files below are the source of the harness; this guide only says when each one comes in:

- `CODING_STANDARDS.md` — before editing code: overrides, written and observed rules.
- `docs/agents/architecture.md` — boundaries and map before a new module.
- `docs/agents/reuse.md` — before creating a util or component.
- `docs/agents/recipes/` — repeated task: follow the recipe for the area.
- `docs/agents/verification.md` — the single command and the order of verification.
- `REVIEW.md` — the review rules.
- `docs/agents/issue-tracker.md` — the tracker conventions (present).
- `docs/agents/domain.md` — how the glossary and the ADRs are consumed (present).

If one of these does not exist, run the `harness-setup` skill before starting the work; it creates
what is missing without installing a gate.

## 1. Open the initiative

- Create `.scratch/<slug>/workflow.md` with the title `# Workflow — <slug>`, in the shape the existing
  files use: `**Mode:** feature`, `**Spec:** pending`, `**Tickets:** pending`, `**Started:** <date>`.
- The slug may be born in Portuguese; the branch name is English and is decided at the end of the grill.
- What the jone already decided before the grill enters `decisions.md` as D-1, D-2, with owner and source.
- Raw issues captured as loose tickets in `.scratch/issues/ISS-NNN-<slug>.md` with `Status: needs-triage`
  are material for opening an initiative; they are not an open work item until triaged.
- The tracker is local markdown, tracked in git: one directory per feature, one file per ticket under
  `issues/`, status as the plain `Status:` line. Conventions in `docs/agents/issue-tracker.md`.

## 2. Grill and domain modelling

- Use the `grilling` and `domain-modeling` skills together, in the same turn as the opening, before
  the spec, tickets and final decisions. Research to answer the grill does not replace it.
- In orchestrator mode, always delegate the interview to an Orca worker; do not run the grill
  yourself. The worker reads the skills and asks the orchestrator via `ask`, never the jone. Without
  a worker, stop and report the blocker.
- The orchestrator answers what the code, the documentation, the agent docs and the memory answer.
  Only escalate to the jone what changes business or is critical risk, in one closed round, with
  options and a recommendation.
- The worker leaves a `grill-report.md`; the orchestrator writes the final artefacts.
- The domain is thin and lives in three places: `GLOSSARY.md`, `docs/adr/` and the API contract. Read
  the glossary before naming anything, and surface an ADR conflict instead of silently overriding it.
- The interview ends with one question alone: the branch name, with an English suggestion.

## 3. Record the decisions

- Every decision that crystallises becomes D-n in `decisions.md`, with decision, reason, source and owner.
- A new term goes into `GLOSSARY.md`; a decision that is hard to reverse goes into `docs/adr/` as the
  next numbered ADR, written in prose: context, options considered, consequences.
- These files are versioned here: commit them with the initiative instead of leaving them untracked.
- A decision that crosses repos is recorded in the repo that owns the effort; this repo points at it.

## 4. Prototype when the screen changes without a mockup

- Only when the change alters the screen and there is no usable mockup in the ticket or the design
  reference. `DESIGN.md` holds the visual system; there is no design-tool source wired to this repo.
- Build 2–3 structurally different variants on the real screen, with realistic data, and deliver
  screenshots and the URL from `pnpm run dev`. The jone picks; the choice goes into the spec and into
  `decisions.md`.
- A cosmetic tweak does not qualify. A visual bug uses before/after, without exploring design.

## 5. Spec

- Write `.scratch/<slug>/spec.md` with status, repo, context, what this repo delivers, acceptance and
  out of scope, following the layout of the specs already there.
- A cross-repo effort says where the full spec lives and covers only this repo's slice.
- Pin the API contract it depends on: endpoint, fields read, and how a schema mismatch is expected to
  behave (the app returns a fallback and warns; it never throws).
- Show the spec as text the jone can read before asking for the go-ahead.
- Only after the yes write `**Spec:** approved · YYYY-MM-DD` in `workflow.md`. An approved spec does
  not release code.

## 6. Tickets

- One file per ticket at `issues/NN-<slug>.md`, numbered from `01`, never a single combined tickets file.
- Vertical slices, with explicit dependencies and `Status: ready-for-agent`.
- Finished work keeps its file with `Status: done`; there is no `done/` folder.
- When the owner asks to “create a ticket for that”, the orchestrator decides from context without asking: an initiative it clearly belongs to → `.scratch/<initiative>/issues/NN-<slug>.md` with `Initiative:` and `Spec:` pointing to the initiative's `spec.md`; otherwise a loose ticket in `.scratch/issues/ISS-NNN-<slug>.md` with `Status: needs-triage`, `Type:`, and empty `Initiative:`. When reasonably unsure, create the loose ticket and never invent an initiative. Say where it was created; only ask if two plausible initiatives would change the work. Use `Status:` without bold; full rules in `docs/agents/issue-tracker.md`.
- Show the tickets and ask for the go-ahead; only after the yes write `**Tickets:** approved · YYYY-MM-DD`.

## 7. Branch and delivery plan

- Record in `workflow.md`: `**Branch:**`, `**Base:**`, `**Target:**`, `**Delivery:**`, `**Cleanup:**`
  and `**Deploy:**`.
- Default of this repository: base `master`, PR to `master`, cleanup `yes`, deploy by Vercel on merge.
- Create the branch from `origin/master`, in the observed `feat/<slug>` style. CI runs on every pull
  request to `master` and on every push to `master`; there is no `testing` branch and no staging
  environment.
- The production site (`dataplaybets.vercel.app`) is built by Vercel from `master`; the repo has no
  deploy command, so merging is publishing.

## 8. Implementation

- Code and tests only through an Orca worker, one ticket per worker; parallel only when there is no
  dependency between the tickets.
- Every briefing carries: ticket, spec, this guide, allowed scope, the repository standards
  (`AGENTS.md` plus the harness), the verification command, the done criterion, and the prohibition to
  approve a step, push, open a PR, merge or deploy.
- Constraints that bite here: plain `<script setup>` JS with no TypeScript; no lodash; components flat
  and auto-imported; Chart.js registered once through the lazy singleton; every API response validated
  by Zod with fallback; numeric display through the formatter helpers, never `toFixed`; Tailwind
  arbitrary pixel values are barred by the lint gate.
- Use TDD on the agreed seams. Test format follows the existing specs: `mountSuspended()`, the Nuxt
  environment per file, mocks centralised in `app/test.setup.ts`.
- The orchestrator reads the report and sends corrections to the worker; it never fixes the code itself.

## 9. Verification and review

The source of the command is `docs/agents/verification.md`; while it does not exist, use the four CI
steps, in this order:

```bash
pnpm lint          # eslint over the repo
pnpm lint:tailwind # arbitrary pixel values
pnpm test:unit     # vitest, single run
pnpm build         # nuxt build
```

- CI runs these gates on every PR to `master`, plus a report-only dependency audit.
- Do not run the gates after every edit: the pre-commit hook runs the affected specs, then prettier and
  eslint on what you touched, and the jone checks the screen on `pnpm run dev`. Run the full set before
  asking for review.
- The pre-push hook runs the whole Vitest suite; a failing suite blocks the push, so run it yourself
  first and read the failure instead of retrying the push.
- Record the baseline before starting: today the suite is 59 spec files. A failure outside the recorded
  baseline blocks delivery.
- There is no type-check: the source has no TypeScript. CI uses Node 24.11.0 and pnpm is pinned at
  9.15.9; do not bump pnpm to fix a lockfile issue, because Vercel runs its own pnpm and the build
  fails with `ERR_PNPM_LOCKFILE_CONFIG_MISMATCH`.
- Before the PR, review on two axes: spec (was what was asked done?) and standards (does it follow the
  repo?). The reviewer rules are in `REVIEW.md`.

## 10. Delivery and cleanup

- The branch that goes to review is linear on `master`: `git rebase master`, check the tree, and run
  the four gates again before pushing.
- Push, PR and merge are the jone's; the agent only acts with explicit authorisation in the turn.
- After delivery: remove the worktree and the working branch, stop the dev server, and commit the
  closing artefacts (spec status, tickets `done`, `**Reviewed:**` in `workflow.md`) in their own
  commit, the way the log already does (`close the … work`).
- Nothing else to tear down: no containers, no local database, no fixture data to clean.

## Artefacts

| File | Owner | Purpose |
|---|---|---|
| `.scratch/<slug>/workflow.md` | orchestrator | branch, delivery plan and approvals |
| `.scratch/<slug>/decisions.md` | orchestrator | D-n with decision, reason, source and owner |
| `.scratch/<slug>/grill-report.md` | grill worker | questions, answers and what was agreed |
| `.scratch/<slug>/spec.md` | orchestrator | what will be built and how it is verified |
| `.scratch/<slug>/issues/NN-*.md` | orchestrator | tickets with dependencies and status |
| `GLOSSARY.md` | orchestrator | domain vocabulary |
| `docs/adr/` | orchestrator | decisions that are hard to reverse |
| `docs/tickets/` | imported | effort history imported with the tracker; reference, not the active tracker |

## Never

- The orchestrator editing code, test or configuration with its own hands.
- A worker approving a step, skipping a step or deciding business.
- Asking for approval of something the jone has not seen.
- Inventing a number or a metric the API does not return.
- Staging files another person or agent left dirty.
