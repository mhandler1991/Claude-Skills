# DESIGN.md template

Only generate this if the project has real architectural decisions worth recording —
not "what's the folder structure" (that's `CLAUDE.md` §4) but "why this shape, and what
did we rule out." If there's nothing here beyond a stack table already in `CLAUDE.md`,
skip this file for this tier and fold the one paragraph that matters into `CLAUDE.md`
§1 (Stack) instead — not `PRD.md`, which is product decisions only and explicitly
excludes architecture detail (see `prd-template.md`'s own scope-discipline note).

Treat every `##` below as optional — include only the sections this project actually
has an answer for.

```markdown
# Design — {{PROJECT_NAME}}

> Architecture and any protocol/visual/licensing decisions worth recording. Read before
> touching {{the specific areas this doc governs}}.
>
> Every claim that states a mitigation or a safety property carries a marker: `[observed: how, on which version or code]` or `[assumed]`. An untested claim must look untested. When the code a claim was observed on moves or is refactored, re-observe it or downgrade it to `[assumed]`.

---

## 1. Shape of the system

{{A short diagram or description of the moving parts and how they talk to each other.
Only worth including if it's non-obvious from the stack table.}}

### Stack

| Layer | Choice | Why |
|---|---|---|
| {{...}} | {{...}} | {{the one-line reason, especially for anything non-default}} |

---

## 2. Data ownership / what's shared and what's not (if applicable)

{{Only if there's more than one writer of anything — multiplayer, sync, a shared file.
State plainly what's shared, what's local-only, and who owns writes to what.}}

---

## 3. Protocol (if applicable)

{{Only if peers/services exchange structured messages. Event types, direction, and the
rules that are not negotiable — e.g. "identity comes from the transport, never the
payload," "validate outbound and inbound, always."}}

---

## 4. {{Domain-specific mechanic}} (if applicable)

{{Any single mechanic that got real design thought and would otherwise get
re-litigated. Name what was ruled out, not just what was chosen; that's what stops the
same debate from happening again in six months.}}

---

## 5. Visual language (if there's a real design system)

{{Type, color, the "one sentence that describes the whole aesthetic" if one exists.}}

---

## 6. Licensing (only if there's third-party IP exposure)

{{What's permitted vs. not, in a two-column table if there's a clear split. Where the
canonical attribution text lives (don't paraphrase a license's required wording into
this file — point to the source).}}

---

## 7. Known risks

{{Table: risk, current standing. Only real, currently-unresolved risks. Omit the
section entirely if there are none yet.}}
```
