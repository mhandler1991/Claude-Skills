# workflow.md template

This file owns the **why** of the branch/CI/deploy/sync loop — written once, in full.
`docs/commands.md` owns the **cheat sheet** — what each command takes, nothing
explained twice.

```markdown
# {{PROJECT_NAME}} — branching, CI/CD and sync workflow

> The developer ↔ Claude loop: how code moves from a feature branch → integration →
> production, what's automated, and exactly what to tell Claude at each step.

---

## 1. The big picture

```
main   ── production
  ▲
  │  PR (dev → main) + tag           👤 you merge, ⚡ /promote opens it
  │
dev    ── integration
  ▲
  │  PR (feature → dev) + merge      ⚡ /start opens · 👤 you merge
  │
feature/<id>-<slug>
```

🚫 Never commit or push directly to `dev` or `main`. Everything goes through a branch
and a PR.

📌 **`dev` is the repository's default branch, deliberately** — GitHub auto-closes an
issue only when a PR merges into the default branch, and every feature PR targets
`dev`. State this once, here.

---

## 2. Automated vs. manual

| Thing | Status | Notes |
|---|---|---|
| Typecheck/lint/test | ⚙️ CI on every PR | Blocks merge |
| Deploy | 🚀 {{automatic/manual, by what trigger}} | |
| {{Any manual test that CI genuinely can't do}} | 🧑‍💻 Manual | {{why CI can't cover it}} |

---

## 3. Standard feature loop

**Two commands, not three.** `/ship` was deprecated once real use showed it held
the only prohibition sweep and the only issue-comment step in the loop, and never got
reliably invoked on its own — a step nobody can point to evidence of running is not a
gate. `/start` now runs end-to-end through "PR is open": implement, self-review against
acceptance criteria, prohibition sweep, checks with real output reported, commit with
actual reasoning in the body, push, open the PR.

| # | Step | Who | Say this |
|---|---|---|---|
| 1 | Start (implement through PR) | 👤→⚡ | `/start {issue}` |
| 2 | Merge | 👤 | — |
| 3 | Sync | 👤→⚡ | `/merged {pr}` |
| 4 | Test | 👤 | — |

**This table is the single source of truth for the loop.** `commands.md` cross-links
here rather than reproducing it.

📌 **Workflow intensity.** This project runs at `CLAUDE.md` §3's setting, which
governs whether `/start` bundles multiple small related issues into one session by
default and whether `/batch-issues` is available at all — but never touches step 2
above. Merge is a human, on every PR, regardless of the setting.

📌 **Repo setup requirement:** `/merged`'s branch cleanup only has an effect if
`delete-branch-on-merge` is enabled on the repo (`gh repo edit
--delete-branch-on-merge`, done once at setup). Without it, the prune
step runs clean and deletes nothing, indefinitely, without ever signaling that
anything's wrong.

📌 One session per issue (or small coupled cluster) — `/start` re-derives everything it
needs from `gh`/`git`, so a fresh session costs nothing.

📌 Anything more than a couple of prompts to implement and verify gets its own issue —
use `/new-issue` to file it in the right shape (milestone, owner label, acceptance
criteria) rather than a bare title.

---

## 4. Promote to production

Say **"promote dev → main"**, or run `/promote`. It opens the `dev → main` PR; you
merge it and tag the release (`v0.{phase}.{patch}`). Tags are the rollback handle —
don't skip them.

---

## 5. Testing before you promote

{{Beyond CI — anything that's only ever caught by hand, and why.}}

---

## 6. Gotchas

{{The scar-tissue section. Only real, previously-hit issues — "pull after every merge,"
a caching quirk, a stale-state trap. State what it looks like when it happens, since
that's what makes the note findable later via search.}}

---

## 7. Issues, milestones, branch naming

📌 **The audit log.** `/merged` posts to the project's `audit-log`-labeled issue every
cycle — most findings there govern this project; some are tagged `kit candidate` and
apply to `project-kickoff` itself, reviewed separately and manually. Read the pinned
issue's own rules comment for the exact format. It's the mechanism for what this
project learns to actually change something, rather than being noticed once and
forgotten.

{{Milestone-to-phase mapping — pulled from `docs/ROADMAP.md`, not re-decided here.
Branch naming convention.}}

---

📌 **"Current phase"**, wherever it's referenced below or in `.claude/skills/`, means
whatever `docs/ROADMAP.md`'s "Current status" section names as active — that section
is the source of truth for it, not a value to guess or carry over from an earlier
conversation.

## 8. What to tell Claude

| Moment | Say this |
|---|---|
| Starting (through PR) | `/start {issue}` — append anything broken or delicate |
| Starting several small related issues together | `/start {issue} {issue} ...` |
| Starting, no issue | "Branch off {{integration-branch}} for `<thing>`, no issue" |
| New work discovered | `/new-issue {description}` |
| Working a batch unattended (solo-trusted only) | `/batch-issues {milestone or issue list}` |
| After merging | `/merged {pr}` |
| Releasing | `/promote`, or say "promote dev → main" |
| Checking the doc set | `/audit-docs` |
| "What commands do I have?" | `/commands` |

---

## 9. When something breaks in a way that resists explanation

{{If this project has had one of these incidents, or is likely to — network/timing
bugs, race conditions — state the debugging discipline: stop explaining, build an
isolation test, instrument the actual distinction that matters, say when a fix is
inferred vs. observed. Skip this section if it doesn't apply yet.}}
```
