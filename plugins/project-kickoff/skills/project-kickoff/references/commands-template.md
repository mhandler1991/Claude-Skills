# commands.md template

Pure cheat sheet. Every explanation of *why* the loop works this way lives in
`workflow.md` — this file only says what each command takes and when to run it.

**The loop is two commands, not three.** `/ship` was deprecated (see
`references/kit-rationale.md`) once real use showed it held the only prohibition
sweep and the only issue-comment step in the whole loop, and never got reliably
invoked separately — `/start` now runs end-to-end through "PR is open."

```markdown
# Commands — cheat sheet

> Source: [`.claude/skills/`](../.claude/skills/). Full mechanics in
> [`workflow.md`](workflow.md) §3 · standards in [`../CLAUDE.md`](../CLAUDE.md).
>
> These are Claude Code **skills**, not the older `.claude/commands/` files — same
> `/name` invocation, but every one below with a side effect is set to
> `disable-model-invocation: true`, so Claude runs it only when you type it.

---

## The loop

```
/start {issue}  →  implement, self-review, sweep, checks, commit, PR  →  👤 merge  →  /merged {pr}  →  👤 test
```

⚠️ **`/merged` and `/promote` take the PR number. `/start` and `/new-issue` take the
issue number or a description.** Different things; easiest mistake to make.

---

## `/start {issue} [{issue} ...] [anything broken]`

*In plain words: picks up one or more tickets, builds them, checks its own work, and opens a pull request for you to review.*

Loads the first issue and the repo state, reads `PRD.md`/`ROADMAP.md` plus only the docs `CLAUDE.md`'s map says apply, branches `feature/{issue}-{slug}` (resuming if it exists), implements, self-reviews each issue's criteria, runs the prohibition sweep and the checks, commits with the decisions in the body, pushes, and opens the PR (`Closes #N` for every issue). Several numbers bundle them into one session and one PR: for issues that depend on each other or are small and related. Text after the numbers is context: what's broken or delicate.

## `/merged {pr}`

*In plain words: after you merge, it tidies up and writes down what shipped.*

Confirms the PR really merged (via GitHub, not local git), syncs the integration branch, deletes the merged branch, finds which issue it closed from the PR text, files any follow-ups first, then posts the completion record (on the issue, or on the PR when there was no issue) and an audit-log entry. Idempotent: it checks for its own earlier comments first. Don't skip it.

## `/promote`

*In plain words: opens the pull request that sends tested work to production. You merge and tag it.*

## `/new-issue {description}`

*In plain words: turns a rough idea into a properly written ticket.*

Writes Purpose, User story, Description, Acceptance criteria, Depends on / Blocks, and a suggested Effort / Model / Command style (Claude's suggestion; you override). Files dependencies first when several tickets are created together.

## `/batch-issues` (solo-trusted workflow intensity only)

*In plain words: works through a pile of independent tickets without checking in between. You still review and merge each one.*

- `/batch-issues Phase 1 - Name`: every eligible open issue in that milestone (the full name exactly as GitHub shows it)
- `/batch-issues 12 15 18`: exactly those issues, separated by spaces
- `/batch-issues`: the milestone `ROADMAP.md` names as current

For issues that are independent of each other. Issues that build on one another belong in one session: `/start 12 15 18`. Eligibility is checked before implementing and again before each PR; a flagged issue still gets a PR, marked for a closer look, and stops the batch.

## `/audit-docs`

*In plain words: checks the docs and commands for the kinds of drift and hazards that build up over time, and reports; it changes nothing unless you say so.*

## `/commands`

*In plain words: lists this project's commands and what each does.* For Claude Code's built-ins run `/help`; for every installed skill run `/skills`.

---

## What stays manual

| Step | Why |
|---|---|
| Merging any PR | You review, you merge |
| Tagging a release | The rollback handle — deliberately not automated |
| {{Any hands-on test a command can't do — device testing, visual QA}} | {{why}} |

---

## Working without an issue

`Branch off {{integration-branch}} for <thing>, no issue` — for spikes/alignment
passes. Branch naming drops the number: `feature/{slug}`.

---

## Fixing a command

They're markdown files in `.claude/skills/<name>/SKILL.md`, version controlled like
anything else. Fix a wrong ritual in a PR, not in muscle memory. If you change how
positional arguments behave, or how any tool/API field behaves, confirm the new
behavior with a real, throwaway test before trusting a fix built on it — this exact
kit had a real bug from skipping that step once.
```
