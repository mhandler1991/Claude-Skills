# Canonical folder structure

Apply this regardless of project, pruned to the tier's doc set. The rule that fixes the
recurring inconsistency: **`README.md`, `CLAUDE.md`, and `LICENSE` live at repo root.
Every other generated doc lives under `docs/`.** No exceptions.

```
<repo-root>/
├── README.md
├── CLAUDE.md
├── LICENSE
├── docs/                          (tier 2+ only)
│   ├── PRD.md
│   ├── ROADMAP.md                 (tier 2+ — phases, done-when bars, milestones)
│   ├── DESIGN.md                  (if this project has one)
│   ├── DATA-MODEL.md              (if this project has one)
│   ├── DEPLOY.md                  (if this project has one)
│   ├── workflow.md                (tier 2+)
│   ├── commands.md                (tier 2+)
│   └── github-setup-pending.md    (local-only kickoffs only; temporary, never in the doc map)
├── .claude/
│   ├── settings.json               (tier 2+ — baseline standing permissions)
│   └── skills/                     (tier 2+)
│       ├── start/SKILL.md         (implements through PR — absorbs the old /ship)
│       ├── merged/SKILL.md
│       ├── promote/SKILL.md
│       ├── new-issue/SKILL.md
│       ├── audit-docs/SKILL.md
│       ├── commands/SKILL.md
│       └── batch-issues/SKILL.md  (only if workflow-intensity is solo-trusted)
├── .github/                        (tier 2+)
│   ├── ISSUE_TEMPLATE/
│   │   ├── feature.md
│   │   └── bug.md
│   └── PULL_REQUEST_TEMPLATE.md
└── src/                            (or whatever the stack calls it — project-specific)
```

Why root vs. `docs/` this way, specifically:

- **`CLAUDE.md` at root** because Claude Code looks for it there by convention.
- **`README.md` at root** because that's the GitHub/npm/every-tool convention.
- **`LICENSE` at root** because GitHub only recognizes it there for license detection.
- **Everything else under `docs/`**, no exceptions — there's no principled reason for
  some internal docs to outrank others enough to sit at root.

Notes on the newer additions:

- **`.claude/settings.json`** holds the project's standing tool permissions (the git/gh/
  build-tool verbs the whole ritual needs), so individual skills only need
  `allowed-tools` entries for what's specific to them, not a repeated baseline. See
  `references/settings-json-template.md`.
- **`.claude/skills/<name>/SKILL.md`**, not `.claude/commands/<name>.md`. Commands were
  merged into skills; the skills path is what unlocks `disable-model-invocation`, which
  this kit relies on for every side-effecting command. Existing `.claude/commands/`
  files a project already has keep working and don't need migrating unless you're
  touching them anyway.
- **`.github/PULL_REQUEST_TEMPLATE.md`** exists so the PR body lives in one file GitHub
  auto-populates on `gh pr create`, instead of being retyped as prose inside `CLAUDE.md`.

A personal, uncommitted override file (`~/.claude/local.md`, `@import`-ed from
`CLAUDE.md`) is optional and project-specific enough that it isn't part of the
generated scaffold — mention it as an available pattern in `CLAUDE.md`, don't create it.

Tier 1 skips `docs/`, `.github/`, and `.claude/` entirely — `CLAUDE.md` and `README.md`
are the whole kit.
