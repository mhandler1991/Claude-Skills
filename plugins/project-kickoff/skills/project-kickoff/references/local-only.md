# Local-only kickoffs

Use this when the person says the kickoff must stay local: "local only", "no GitHub", "don't push", "no remote yet". The rule is narrow: skip what needs a remote or `gh`, and nothing else. A local file never gets skipped because it sits near a GitHub step.

## What still runs

Every step that writes a local file, exactly as in a normal kickoff:

- All the tier's docs, `CLAUDE.md`, `LICENSE`, the folder scaffold and the stack skeleton.
- `.claude/skills/` (and `probe-args` when the probe applies).
- `.github/ISSUE_TEMPLATE/*` and `.github/PULL_REQUEST_TEMPLATE.md`. They are plain files; GitHub reads them later.
- `.claude/settings.json` (`github-setup.md` section 6). It is a local file. If the write is refused or the parse check fails, do not skip it: see "Files not written" below.
- A local `git init -b main` is fine when no repo exists. Leave everything uncommitted unless the person asks for a commit.

## What is skipped

Only steps that call `gh`, push, or need a remote: create the repo, default branch and delete-branch-on-merge, milestones, labels, the audit-log issue, seed issues. Never run them "just to check". Say so in one line when you start the local-only path, and again in the closing summary.

## The pending file

Write `docs/github-setup-pending.md` so nothing skipped is lost. Fixed shape:

```markdown
# GitHub setup: pending (delete this file once done)

> The kickoff on {{date}} was local-only by owner decision (`RATIONALE.md` {{R-number}}). These are the GitHub steps it skipped, in the order to run them once a remote exists. Every name below is copied from `ROADMAP.md` and the templates.

**Assumed remote:** `{{owner}}/{{repo}}`. Say where this assumption is baked into generated files (for example the milestone lookup in `.claude/skills/new-issue/SKILL.md`) so it can be corrected in the same PR that deletes this file.

## 1. Repo and branches
{{Commands with real values: create the repo, push, default branch, delete-branch-on-merge. Include the reason default branch comes before any issue.}}

## 2. Milestones
{{One command per phase, titles verbatim from ROADMAP.md.}}

## 3. Labels
{{The label commands from github-setup.md.}}

## 4. Audit-log issue
{{Title, label and the filled body from references/audit-log-template.md.}}

## 5. Seed issues
{{Each issue in dependency order, full ticket shape, "Depends on" naming the issue by letter until real numbers exist.}}

## Files not written
{{Only if something could not be written. For each: path, the reason in one line, and the complete content in a fenced block. For settings.json the content is the complete, parsed-clean file. Omit this heading when there is nothing to list.}}
```

Rules for it:

- Every command is complete and copy-pasteable, with no `{{placeholders}}` left in the generated file.
- It is temporary: do not list it in the `CLAUDE.md` doc map, and do not count it as a project doc.
- Record the local-only decision in `docs/RATIONALE.md` as the next free R-number, since every decision cites its source.
- Generated skills still assume a remote at `{{owner}}/{{repo}}`; name that assumption in the pending file's "Assumed remote" line.

## Files not written

This also applies to normal kickoffs, not only local-only ones. After writing a file Claude Code may refuse (above all `.claude/settings.json`), confirm it exists and parses. If it doesn't, never drop it silently. Put the complete file in the closing summary (normal kickoff) or in the pending file under "Files not written" (local-only), and say plainly that it was not written and why.
