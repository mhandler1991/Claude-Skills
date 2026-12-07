# Audit log — template

Tier 2+. Generated once at setup as a permanent, never-closed GitHub issue — the
running record `/merged` posts to every cycle, and the mechanism for a finding to
reach beyond this one project into `project-kickoff` itself, not just this project's
own `CLAUDE.md`. Adapted from a real project's own running log, built independently of
this kit and folded back in once it proved itself — this whole file exists because
that log kept surfacing exactly the kind of thing worth generalizing.

**Create it directly with `gh issue create`, not from `.github/ISSUE_TEMPLATE`** — the
feature/bug templates are for work items with acceptance criteria; this issue
explicitly has neither and never closes. Give it a stable, greppable label
(`audit-log`) so `/merged` can find it by label rather than a hardcoded issue number,
which would differ per project and be exactly the kind of unverified assumption
`references/probe-and-verify.md` exists to warn against.

```markdown
Audit log: findings, inconsistencies and suggestions, one comment per cycle

# 🚫 Never close this issue.

This is {{PROJECT_NAME}}'s running findings log. It is append-only, it has no
acceptance criteria, and it is not a work item. `/merged` posts one comment per cycle
— every cycle, including ones with nothing to report.

Its purpose is twofold: govern what this project should do differently, and flag
anything that should govern every project this kit generates, not just this one.

---

## 1. What goes in

A finding qualifies on two tests. Both, not either.

1. **Transferable.** It would apply to another session, another issue — or, for the
   sharpest findings, another project entirely. "Issue #5 needed a `cache: npm` line"
   is not a finding. "A status check that no ruleset requires does not block anything,
   so an acceptance criterion phrased as 'blocks merge' is half repo-config" is.
2. **Evidenced from this cycle.** A real command and its real output, a real file, a
   real number. No speculation, no "it would probably be better if."

**"No findings" is a normal, expected outcome — and the common one.** A cycle that
produced none says so in one line. Manufacturing filler to look thorough destroys the
signal this log exists to carry.

### What does not go here

| Not this | Where it goes |
|---|---|
| Discovered work to be done | A real issue — `/new-issue`, linked from the completion record |
| What shipped, and why | The `## Shipped in #{PR}` comment on the issue |
| A standard that is now settled for this project | `CLAUDE.md` — a finding may *cause* that edit, and should say so |
| A pattern that would apply to any project this kit generates, not just this one | Tag it `kit candidate` below — reviewed manually against `project-kickoff`'s own templates, not folded silently into this project's `CLAUDE.md` |
| Ordinary implementation choices | The commit body and the PR |

---

## 2. Comment shape

One comment per cycle, headed by the PR number, so the step is idempotent and any entry is addressable as `#{PR}/F{n}`. Entries that aren't a merge cycle (kickoff, an audit, a session cost review) are headed `## {what} — {date}` and say "Not a /merged cycle". Post findings as comments, never by editing this issue's body, which holds the rules.

```markdown
## Cycle #{PR} — {issue title}

### F1. {The finding, stated as a transferable rule in one line}
- **Category:** workflow · tooling · docs · process · code-standard · repo-config
- **Evidence (fact):** what actually happened. Command, output, file, number. Nothing inferred.
- **Interpretation (opinion, optional):** what you think it means or what to do about it, labeled as opinion.
- **Response:** what was done about it now: an edit, an issue number, `kit candidate`, or `logged only`.
- **Confidence:** N/10. 10 observed and reproduced · 8-9 observed once · 5-7 strong reasoning, not observed here · 2-4 weak or indirect · 1 a guess

_Authored by Claude._
```

An unconfirmed finding is a hypothesis for the next cycle to confirm or kill; say plainly when a fix is inferred rather than observed (`docs/ROADMAP.md`, "How to iterate").

When a cycle produced nothing:

```markdown
## Cycle #{PR} — {issue title}

No findings.
```

Add a one-line note on why when the cycle had real friction that resolved itself cleanly.

---

## 3. Reviewing `kit candidate` findings

Periodically — there's no fixed cadence — read through this log filtered to
`kit candidate` responses and bring them to a `project-kickoff`-focused session for
review. This is deliberately manual for now: it's the one place in this kit that
reaches outside the current project to change something shared across all of them, and
that's not a decision to automate without first thinking through what it should and
shouldn't be allowed to do unattended.
```
