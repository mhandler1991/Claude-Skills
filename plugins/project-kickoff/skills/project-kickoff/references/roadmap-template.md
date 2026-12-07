# ROADMAP.md template

Tier 2+ only. This file exists so "a phase's plan or status changed" doesn't have to
touch `PRD.md`, which should only change when an actual product decision changes.
Expect this file to be edited often — that's the point of splitting it out.

**Update trigger:** a phase's plan, order, or status changes. Not a product decision
(that's `PRD.md`) and not the git mechanics of shipping a phase's issues (that's
`docs/workflow.md`).

```markdown
# Roadmap — {{PROJECT_NAME}}

> Build order and phase status. Product decisions live in `PRD.md` — this file assumes
> them and doesn't re-argue them.

---

## Build order

**Do not reorder** — later phases may depend on earlier ones being proven. Each phase
should be independently testable and leave the project in a usable state.

### Phase {{N}} — {{name}}

{{What ships, in a sentence or two. This is a map, not a spec — if a phase's acceptance
criteria depend on decisions not yet made, say so rather than inventing plausible ones;
the real acceptance criteria land on the GitHub issue when the phase is sharpened.}}

**Done when:** {{one testable sentence — not "feature complete."}}

**Milestone:** `{{milestone name, matching the GitHub milestone exactly}}`

{{Repeat per phase.}}

---

## Current status

{{Which phase is active, and — only if useful — a one-line note on what's blocking or
what got discovered mid-phase. Keep this thin; the GitHub milestone/issue list is the
actual source of truth for what's done, this is just the map.}}

```bash
gh issue list --milestone "{{current phase}}"    # what this phase still owes
```

---

## How to iterate

{{The build → test → learn loop, if there's anything project-specific about it beyond
the git ritual (which is `docs/workflow.md`'s job). Often just a line or two: e.g. "play
a session before polishing" or "hand it to someone who hasn't seen it and watch
silently." This paragraph alone is skippable if there's nothing project-specific to
add — the line below it is not.}}

**Always include, regardless of project:** never ship a fix that hasn't been observed
working, and say plainly when a fix is inferred rather than confirmed — so the next
session targets the right thing instead of confirming a guess that was never actually
checked. This is the same discipline `CLAUDE.md` applies to tools and APIs, stated
here as a rule for the person and the process, not just the tooling: a
confidently-stated fix that was never observed to work is worse than one honestly
labeled as unverified.
```
