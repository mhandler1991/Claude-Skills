# Tiering — how much doc kit a project actually needs

Generating the full seven-document kit for every project is the mistake this file
exists to prevent. A weekend mod does not need a `DATA-MODEL.md`. Ask these, in order,
and stop as soon as the tier is clear — don't work through all four questions if the
first two already settled it.

## The questions

1. **Does anyone else's device or data touch this?** Networking, multiplayer, sync
   with a service you don't control, an API other people call. "No" strongly suggests
   Tier 1 or 2.
2. **Is there structured content or a save/data format that outlives one run and that
   something else (a future version, another tool, a person editing it by hand) depends
   on staying stable?** A character-sheet format, a plugin/pack schema, a config file
   other users author. "No" means no `DATA-MODEL.md`.
3. **Does the deploy target have a real gotcha beyond "push and it builds"?** Subpath
   hosting, app-store review, a licensing constraint on shipped content, a platform
   that silently breaks a common assumption. "No" means fold deploy notes into
   `README.md` instead of a dedicated `DEPLOY.md`.
4. **Will this get worked in phases across multiple sessions/weeks, or is it close to
   one-shot?** Multi-session work is what justifies `ROADMAP.md` + `workflow.md` +
   `commands.md` + GitHub milestones. A one-shot script doesn't need a ritual for a
   ritual it won't repeat.

## Tiers

### Tier 1 — Utility
Scripts, small mods, one-off tools, weekend builds.

**Docs:** `README.md` + `CLAUDE.md` (slim — stack, ground rules, structure; no git
ritual section, no doc map). No `docs/` folder at all.
**GitHub / `.claude/skills/`:** issues only if the user asks; no milestones, no
skills-based commands.

### Tier 2 — App
A solo or small-scope app with some ongoing life — you'll come back to it across
sessions, but it's one platform, one deploy target, no other party's data in the loop.

**Docs:** `README.md`, `CLAUDE.md` (routes, doesn't restate), `docs/PRD.md`,
`docs/ROADMAP.md`, `docs/workflow.md`, `docs/commands.md`. Add `docs/DESIGN.md` only if
the architecture has real decisions worth recording beyond what fits in `CLAUDE.md` §1.
Add `docs/DATA-MODEL.md` only if question 2 above was "yes." Add `docs/DEPLOY.md` only
if question 3 was "yes" — otherwise a short section in `README.md` covers it.
**GitHub:** milestones per phase, `.github/ISSUE_TEMPLATE/{feature,bug}.md`,
`.github/PULL_REQUEST_TEMPLATE.md`, `.claude/settings.json` baseline permissions, and
an `audit-log`-labeled issue (`references/audit-log-template.md`) that `/merged`
posts to every cycle.
**`.claude/skills/`:** `start`, `merged`, `promote`, `new-issue`, `audit-docs`,
`commands` — the full set (`start` runs end-to-end through the opened PR; there's no
separate `ship` step — see `references/kit-rationale.md` for why). Add
`batch-issues` only if the workflow-intensity setting (`CLAUDE.md` §3) is
`solo-trusted` — it's the one skill in this kit that isn't tier-gated but
setting-gated. There's no reduced version of the skill set for tier 2 vs. tier 3; the
doc set scales with complexity, the ritual doesn't need to.

### Tier 3 — Platform
Networked, multi-user, or carrying real licensing/IP exposure; a roadmap that spans
real phases; content or data that other people's tools or files depend on.

**Docs:** the full set — `README.md`, `CLAUDE.md`, `docs/PRD.md`, `docs/ROADMAP.md`,
`docs/DESIGN.md`, `docs/DATA-MODEL.md`, `docs/DEPLOY.md`, `docs/workflow.md`,
`docs/commands.md`.
**GitHub / `.claude/skills/`:** same as tier 2 — milestones, issue templates, PR
template, settings.json, and the full skills set. Nothing about tier 3 needs a *bigger*
ritual, only a bigger doc set.

## When it's a close call

Default down a tier. A missing `DESIGN.md` costs one sentence in a future session
("actually, let's write down why we picked X"); a `DESIGN.md` that was generated on
spec and never matched reality is a file that lies to every session that reads it.
