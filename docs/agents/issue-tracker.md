# Issue tracker: Local Markdown

Issues and specs for this repo live as markdown files in `.scratch/` inside this repo, tracked in git.

## Conventions

- One feature per directory: `.scratch/<feature-slug>/`
- The spec is `.scratch/<feature-slug>/spec.md`
- Implementation issues are one file per ticket at `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbered from `01`, never a single combined tickets file
- Triage state is the plain `Status:` line near the top of each issue file — one of the triage roles (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`) or `done` once the work is finished (see `triage-labels.md`). `resolved` belongs to wayfinding children only
- A finished ticket keeps its file in `issues/` with `Status: done`; there is no `done/` folder
- Comments and conversation history append to the bottom of the file under a `## Comments` heading
- Cross-repo features: the spec lives once, in the repo that owns the effort. A repo that only owns some tickets keeps them here and adds a `README.md` in the feature directory pointing at the owner's spec

## When a skill says "publish to the issue tracker"

Create a new file under `.scratch/<feature-slug>/` in this repo (creating the directory if needed).

## When a skill says "fetch the relevant ticket"

Read the file at the referenced path. The user will normally pass the path or the issue number directly.

## Loose tickets

The loose-ticket backlog is `.scratch/issues/`. A loose ticket may live there permanently without belonging to any initiative or epic; the folder is not a mandatory gateway for initiatives.

- One file per ticket: `.scratch/issues/ISS-NNN-<slug>.md`, with `ID: ISS-NNN` at the top. `ISS-NNN` is a global sequential number for this repository, assigned on creation and never renumbered.
- Minimum fields: `Status:` (always plain, never bold) with one of the values in `triage-labels.md`; `Type:` (`fix`, `investigation`, or `debt`); `Initiative:` empty when there is none.
- A quick fix without an initiative uses the same file from capture to close (`needs-triage` → `ready-for-agent` → `done`, or `wontfix`); an untriaged investigation stays in `.scratch/issues/` with history under `## Comments`.
- Exit is `done` or `wontfix` in the same file. Moving to `.scratch/<initiative>/issues/NN-<slug>.md` is optional, only when the ticket grows or makes sense to group into an epic; when moving, record the original `ISS-NNN` in the body.
- `/to-tickets` keeps writing `.scratch/<feature-slug>/issues/NN-<slug>.md`; the initiative convention is unchanged. `/triage` and open-ticket discovery also scan `.scratch/issues/ISS-*.md`.

### Orchestrator ticket-creation rule

When the owner asks for a ticket (“create a ticket for that”), the orchestrator decides from context without asking and says where it created:

1. If the subject belongs to an open initiative or clearly fits one (e.g., a tweak to something in the initiative's `spec.md`, or the owner named the initiative), create `.scratch/<initiative>/issues/NN-<slug>.md` with the next free `NN`, `Status:` according to how specified it is, `Initiative: <slug>`, and `Spec:` pointing to the initiative's `spec.md`.
2. If the subject is loose, still needs triage or investigation, is a quick fix without an epic, or no open initiative contains it, create `.scratch/issues/ISS-NNN-<slug>.md` with global sequential `ID: ISS-NNN`, `Status: needs-triage`, `Type:`, and empty `Initiative:`.
3. When reasonably unsure, do not invent an initiative: create it as a loose ticket in `.scratch/issues/` and record the context; later triage decides whether to move it.
4. The orchestrator decides from context and says where it created; it only asks if there are two plausible initiatives and the choice changes the work.
5. When creating a loose ticket, use the next `ISS-NNN` by looking at the highest existing number in `.scratch/issues/`; never renumber an ID.

Loose-ticket skeleton:

```markdown
ID: ISS-001
Status: needs-triage
Type: fix
Initiative:

# <title>

<report or context>

## Comments
```

## Wayfinding operations

Used by `/wayfinder`. The **map** is a file with one **child** file per ticket.

- **Map**: `.scratch/<effort>/map.md` (the Notes / Decisions-so-far / Fog body)
- **Child ticket**: `.scratch/<effort>/issues/NN-<slug>.md`, numbered from `01`, with the question in the body. A `Type:` line records the ticket type (`research`/`prototype`/`grilling`/`task`); a `Status:` line records `claimed`/`resolved`
- **Blocking**: a `Blocked by: NN, NN` line near the top. A ticket is unblocked when every file it lists is `resolved`
- **Frontier**: scan `.scratch/<effort>/issues/` for files that are open, unblocked, and unclaimed; first by number wins
- **Claim**: set `Status: claimed` and save before any work
- **Resolve**: append the answer under an `## Answer` heading, set `Status: resolved`, then append a context pointer (gist + link) to the map's Decisions-so-far in `map.md`
