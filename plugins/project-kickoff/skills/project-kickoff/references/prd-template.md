# PRD template

Fill this through conversation, in order. Don't move to `ROADMAP.md` or any other doc
until this whole file is confirmed.

**Scope discipline:** this file is product decisions only — what to build, why, the
rules that govern it, and how you'll know it worked. It is **not** the build order or
phase status (that's `docs/ROADMAP.md`), not the git ritual (that's `docs/workflow.md`),
and not architecture detail (that's `docs/DESIGN.md`, if this tier has one). Update
trigger for this file specifically: **a product decision changed** — not "a phase
slipped" or "we finished Phase 2," which are `ROADMAP.md`'s job.

```markdown
# PRD — {{PROJECT_NAME}}

> Code name: **{{CODE_NAME}}** (if the public name isn't settled yet)

---

## 1. What this is

{{One or two sentences: what it does, who it's for.}}

### What it is not

{{2-4 bullets ruling out adjacent things people might assume — this prevents scope
creep from someone (including future-you) assuming a feature that was never intended.}}

---

## 2. Why it exists

{{The actual friction being removed. Concrete, not aspirational — "nobody can see
everyone's HP" beats "improve the player experience."}}

---

## 3. Principles

> These decide arguments. When a feature conflicts with one of these, the principle
> wins.

{{3-5 numbered principles. Each is a rule terse enough to invoke mid-session, with one
line of why it exists. Ask the user directly: "what should win a disagreement about
this project?" If they can't articulate any yet, propose candidates drawn from what
they've said about the idea so far and let them correct you — don't skip this section
for lack of an easy answer, it's the highest-leverage part of the doc.}}

---

## 4. Scope

### In scope

| Area | What |
|---|---|
| {{...}} | {{...}} |

### Out of scope, permanently

{{Bullets. Things that are *never* getting built, not just "not yet."}}

### Deferred

| Item | Why deferred |
|---|---|
| {{...}} | {{A reason, not just a placement in a later phase — the phase itself lives
in `docs/ROADMAP.md`, not here.}} |

---

## 5. Success

**The bar:** {{the one sentence that means this worked.}}

Secondary signals: {{2-3 bullets.}}
```

For build order, phases, and "done when" bars, see `docs/ROADMAP.md`
(`references/roadmap-template.md`) — tier 2+ only.
