# .claude/skills/promote/SKILL.md template

```markdown
---
description: Open the integration-to-production promotion PR
disable-model-invocation: true
allowed-tools: Bash(git fetch:*), Bash(git log:*), Bash(gh pr create:*), Bash(gh pr list:*), Bash({{typecheck command}}:*), Bash({{lint command}}:*), Bash({{test command}}:*)
---

# Promote {{integration-branch}} → {{production-branch}}

## Before

- Fetch latest: !`git fetch origin --quiet`
- Recent history on {{integration-branch}}: !`git log --oneline -10 origin/{{integration-branch}}`
- Commits ahead of {{production-branch}}: !`git log --oneline origin/{{production-branch}}..origin/{{integration-branch}}`

## Sequence

1. Confirm CI is green on {{integration-branch}} before opening anything. A red integration branch is never promoted.
2. If there's any doubt CI covered them, run this project's checks as one chained command:
   ```bash
   {{typecheck command}} && {{lint command}} && {{test command}}
   ```
3. Open the PR from {{integration-branch}} into {{production-branch}} using the promotion shape in `.github/PULL_REQUEST_TEMPLATE.md`: a one-line summary of what's included and a reminder to tag after merge. End the body with "Authored by Claude."
4. Do not merge or tag it yourself. Report the PR URL and stop, in two or three plain sentences.

After you merge: tag the release (`v0.{phase}.{patch}`) and push it with `git push origin {{production-branch}} --tags`. Tags are the rollback handle, so this is deliberately manual.
```

No arguments: it always promotes the current state of {{integration-branch}}. `disable-model-invocation: true` because you decide when a release goes out.
