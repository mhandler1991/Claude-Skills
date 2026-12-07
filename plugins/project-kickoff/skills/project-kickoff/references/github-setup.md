# GitHub setup

Run once, after `docs/PRD.md` and `docs/ROADMAP.md` are confirmed and a repo exists (or
right after creating one). Batch every `gh` call into as few round-trips as possible.

Sections 4 to 6 write local files only and run in every kickoff, including a local-only one (`references/local-only.md`). Sections 1 to 3, 7 and 8 need a remote and `gh`.

## 1. Set the default branch and branch cleanup (tier 2+)

```bash
gh repo edit --default-branch dev
gh repo edit --delete-branch-on-merge
```

Do the default-branch change **before** creating any issues — GitHub only auto-closes
an issue when a PR merges into the default branch, so getting this backwards silently
breaks `Closes #N` for every issue created before the fix.

**`--delete-branch-on-merge` is not optional.** `/merged`'s cleanup step
(`git remote prune origin`) only removes tracking refs whose remote branch is already
gone — without this setting, it runs clean and deletes nothing, forever, with no
error to signal the problem. This was found the hard way: three merged PRs in a real
project all left their remote branches sitting there because this setting was never
turned on, and the cleanup step looked like it was working the whole time.

## 2. Milestones — one per phase from ROADMAP.md

**Use the exact string from each phase's `**Milestone:**` field in `docs/ROADMAP.md`,
verbatim** — not a shortened or reworded version. "Foundation" and "Phase 0" below are
illustrative; read the real names out of the file you just wrote, don't improvise them
here. A mismatch between what `ROADMAP.md` says and what actually got created is
exactly the kind of drift `/audit-docs` checks for later — avoid creating it at setup.

```bash
gh api repos/{owner}/{repo}/milestones -f title="Foundation" -f description="{{one line from the PRD}}"
gh api repos/{owner}/{repo}/milestones -f title="Phase 0" -f description="{{...}}"
# one per phase named in docs/ROADMAP.md — batch these, don't space them across turns
```

## 3. Labels

```bash
gh label create "owner:claude" --color "1D76DB" --description "Claude implements this"
gh label create "owner:you" --color "D93F0B" --description "Manual — a setting, a device test, a judgement call"
gh label create "blocked" --color "999999" --description "Waiting on an earlier phase or an external decision"
```

## 4. Issue templates (tier 2 and 3, unconditionally)

`.github/ISSUE_TEMPLATE/feature.md`:

```markdown
---
name: Feature
about: A unit of work tied to the build order
labels: owner:claude
---

## Purpose
Why this exists. Name the ROADMAP phase bar it moves, and whether it clears it.

## User story
As a {who}, I want {what}, so that {why}. (Internal tooling with no user-facing angle: write "None, internal".)

## Description / context
What's built or changed; links to the docs that own the facts.

## Acceptance criteria
- [ ] A property to verify, not a literal command, and one a broken implementation could not satisfy.

## Depends on / Blocks
Depends on: #N or None. Blocks: #N or None.

## Effort / model (a suggestion; the owner overrides)
Effort: XS | S | M | L. Model: haiku | sonnet | opus, with a one-line reason.
Command style: relaxed | strict. Strict if this touches untrusted input, permissions or auth, or irreversible operations; otherwise relaxed.
```

`.github/ISSUE_TEMPLATE/bug.md`:

```markdown
---
name: Bug
about: Something behaved differently than expected
labels: owner:claude
---

## What happened

## What you expected

## Repro steps

## Console output (if relevant)
```

## 5. PR template

Write `.github/PULL_REQUEST_TEMPLATE.md` from `references/pr-template.md`. This is
what `/start` and `/promote` fill in — it isn't retyped into `CLAUDE.md`.

## 6. `.claude/settings.json` baseline permissions

Write from `references/settings-json-template.md`, filled with this project's actual
verbs (its test/lint/build command, its actual git/gh usage). This is what lets each
skill's own `allowed-tools` stay narrow — the standing baseline covers the routine
stuff, the skill only adds what's specific to it.

This is a local file: write it in a local-only kickoff too. After writing, confirm it exists and parses (`python3 -c 'import json; json.load(open(".claude/settings.json"))'` or any JSON parser). If Claude Code refuses the write or the parse fails, do not leave it out: give the complete validated file to the person (closing summary, or the pending file's "Files not written" section) and say it was not written.

## 7. Seed the Phase 0 / Foundation issues

Draft one issue per unit of work from `docs/ROADMAP.md`'s first phase, each in the feature-template shape above. Decide the dependency order first: an issue whose criteria need something another produces depends on it. **Create dependencies first** and capture the number `gh` returns, so each dependent's "Depends on" cites a real number. A batch created together with no recorded order once made every later bundling decision re-read every issue body.

```bash
gh issue create --title "{{...}}" --milestone "Phase 0" --label "owner:claude" --body "{{the ticket}}"
```

Confirm afterward with `gh issue list --milestone "Phase 0"`.

## 8. The audit log issue (tier 2+)

Create once, from `references/audit-log-template.md` — not from
`.github/ISSUE_TEMPLATE`, since this issue is explicitly not a work item and never
closes:

```bash
gh label create "audit-log" --color "5319E7" --description "The running findings log — never close, never work off like a normal issue"
gh issue create --title "Audit log: findings, inconsistencies and suggestions, one comment per cycle" --label "audit-log" --body "$(cat <<'EOF'
{{the body from references/audit-log-template.md, filled in}}
EOF
)"
```

`/merged` finds this issue by its `audit-log` label
(`gh issue list --label audit-log --state open --json number`) rather than a
hardcoded number, since the number differs per project.

## 9. Community health files — not generated by default

`CODEOWNERS`, `SECURITY.md`, `CONTRIBUTING.md` only matter once a repo expects outside
contributors. Skip them for a solo tier 2/3 project; mention as an option if the
project is tier 3 and going public.
