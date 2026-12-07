# README.md template

The human-facing front door. Keep it short; the doc map in `CLAUDE.md` is where the
depth lives.

```markdown
# {{PROJECT_NAME}}

{{One or two sentences — what it does, who it's for.}}

{{If tier 1 with no dedicated DEPLOY.md: one line here on how it's hosted/run instead.}}

---

## What it does

- {{bullet per major capability}}

## What it deliberately does not do

- {{bullet per thing ruled out — pulled from the PRD's "what this is not"}}

---

## Getting started

Install and run:

```bash
{{install command}}
{{run command}}
```

Checks:

```bash
{{test command}}
{{typecheck/lint command, if any}}
{{build command}}
```

---

## Documentation

{{Tier 2+ only — mirrors CLAUDE.md's doc map, both content and order, phrased for a
human landing on the repo for the first time.}}

| File | What it covers |
|---|---|
| `CLAUDE.md` | Development standards |
| `docs/PRD.md` | What we're building, why, principles, scope |
| `docs/ROADMAP.md` | Build order, phase status |
| `docs/DESIGN.md` | Architecture (if this project has one) |
| `docs/DATA-MODEL.md` | Schema/format (if this project has one) |
| `docs/DEPLOY.md` | Hosting (if this project has one) |
| `docs/workflow.md` | Branching, CI, the sync loop |
| `docs/commands.md` | Cheat sheet for the `.claude/skills/` commands |

---

## Known limitations

{{Only real, current ones. Skip the section if there are none yet.}}

---

## Licence and attribution (if applicable)

{{Only if there's a license/attribution requirement beyond a plain open-source license
badge.}}
```
