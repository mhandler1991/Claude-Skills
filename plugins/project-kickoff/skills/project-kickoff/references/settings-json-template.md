# .claude/settings.json template

Project-level, committed to the repo (personal overrides go in the gitignored
`.claude/settings.local.json` instead — mention that split in a comment or in
`CLAUDE.md`, don't generate the local file). This holds the **standing** tool
permissions the whole ritual needs, so individual skills' `allowed-tools` only need to
cover what's specific to that skill, not repeat a baseline.

Fill in the verbs this project's ritual actually uses — don't paste a generic
everything-allowed list. Tool-level, colon-based prefix matching
(`Bash(git:*)`), matching what's used in practice across this kit's own skills:

```json
{
  "permissions": {
    "allow": [
      "Bash(git status:*)",
      "Bash(git branch:*)",
      "Bash(git log:*)",
      "Bash(git diff:*)",
      "Bash(git fetch:*)",
      "Bash(git checkout:*)",
      "Bash(git pull:*)",
      "Bash(git push:*)",
      "Bash(git add:*)",
      "Bash(git commit:*)",
      "Bash(git remote prune:*)",
      "Bash(gh issue view:*)",
      "Bash(gh issue list:*)",
      "Bash(gh issue create:*)",
      "Bash(gh issue comment:*)",
      "Bash(gh pr view:*)",
      "Bash(gh pr list:*)",
      "Bash(gh pr create:*)",
      "Bash({{typecheck command}}:*)",
      "Bash({{lint command}}:*)",
      "Bash({{test command}}:*)"
    ],
    "deny": [
      "Bash(git push --force:*)",
      "Bash(git reset --hard:*)",
      "Bash(git clean -fd:*)",
      "Bash(rm -rf:*)"
    ]
  }
}
```

The `deny` list is the mechanical backstop for the written rule in `CLAUDE.md` §2
("`/start`, `/merged`, and `/promote` never force-push or hard-reset"). Deny rules win
over allow rules unconditionally, so this holds even if a skill's own `allowed-tools`
is written more broadly than it should be — belt and suspenders, not a replacement for
the written policy.

**`git branch -D` is deliberately *not* in this deny list**, even though it's a
force-delete. `/merged` legitimately needs it — after confirming via the GitHub API
that a PR actually merged, deleting the confirmed branch with `-D` is correct, because
`git branch -d`'s local-ancestry check stops working once a repo squash-merges with
`delete-branch-on-merge` enabled (the local branch tip is never an ancestor of the
integration branch after a squash, so `-d` fails on *every* merge, not just bad ones).
The API confirmation in `/merged` step 1 is the real safety gate here, not the
permission system — denying `git branch -D` blanket would just break the one place
this project actually needs it. An earlier draft of this template got this wrong.

Tier 1 doesn't get this file — there's no ritual for it to back.

## If the project runs headless or unattended sessions

Ask at kickoff. An allow list that is all `Bash(...)` works interactively (the trust dialog and in-flight approval cover edits) and is silently useless headless: a session was denied its only file write, committed nothing, and still reported "completed". If the project spawns sessions (CI, scripts, workers), also grant file editing, scoped to the workspace those sessions run in (for example `Edit(**)` and `Write(**)`), and have the run check `permission_denials` rather than trust the outcome field. Newly spawned worktrees are untrusted paths, so confirm the repo's settings are actually honored there.

Claude can't add these itself: editing `.claude/settings.json` is refused in-session even with approval (`docs/RATIONALE.md` R13). Hand the person the complete corrected file, validated with a JSON parser, never "add these lines at the top".
