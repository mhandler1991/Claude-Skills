# .github/PULL_REQUEST_TEMPLATE.md template

The one canonical home for the PR body shape; `CLAUDE.md` §9 points here. GitHub fills it in on `gh pr create`, so `/start` and `/promote` only fill it in.

```markdown
## [#{issue}] {Issue title}

Closes #{issue}

### What
- {{what was implemented}}

### Decisions and what was rejected
{{Choices made and alternatives considered. Facts only; this section should already be filled from the commit body, which GitHub seeds into the PR body. If it's empty, the commit message was too thin.}}

### Interpretation (opinion, editable)
{{Anything uncertain or contested about why. Kept here, not in the commit, because a PR body can still be corrected and a commit can't without a force-push.}}

### Files changed
- `{{path}}`: new / modified

### Checks
- [ ] Typecheck / lint / test clean (counts quoted from the output, written after it ran)
- [ ] Smoke test passing (if this project has one)
- [ ] No licensed content added (if this project has that constraint)
- [ ] Limits live in the constants file, not hardcoded
- [ ] Docs updated if a schema, protocol or product decision changed

_Authored by Claude._
```

For the `dev` to `main` promotion PR (opened by `/promote`) a shorter shape is enough:

```markdown
## Promote dev → main

{{One line: what this release includes, or a pointer to the milestone.}}

- [ ] CI green on `dev`
- [ ] Tagged after merge (format in `docs/workflow.md` §4)

_Authored by Claude._
```

Use `.github/PULL_REQUEST_TEMPLATE/` (a folder) with `feature.md` and `promote.md` only if the project has enough PR variety to justify the split.
