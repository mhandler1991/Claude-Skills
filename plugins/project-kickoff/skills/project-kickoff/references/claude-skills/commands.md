# .claude/skills/commands/SKILL.md template

One trivial injected command, and Claude reads the rest itself. (A shell-pipeline version once had no matching grant and failed silently; history in `references/kit-rationale.md`.)

```markdown
---
description: List this project's own .claude/skills/ commands and what each one does
allowed-tools: Bash(ls:*)
---

# This project's commands

!`ls -1 .claude/skills/`

Read each `SKILL.md` listed above with your Read tool. For each one except `commands` itself, report:

- `/{name}`: its `description` field
- whether it is `disable-model-invocation: true` (if so, "you invoke this; Claude won't run it on its own")

For Claude Code's built-in commands run `/help`. For every installed skill including bundled ones run `/skills`.
```

Scoped to this project's own commands only. No `disable-model-invocation`: it's read-only, so Claude may run it if asked "what commands do I have here?" The core loop is `/start` then you merge then `/merged`; `/promote`, `/new-issue`, `/batch-issues`, `/audit-docs` and `/commands` sit alongside it.
