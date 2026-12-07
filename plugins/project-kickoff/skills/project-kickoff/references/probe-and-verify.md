# Probe and verify — don't trust a name, trust what you observed

This file started as a check for one specific bug (positional argument indexing) and
generalizes to a broader discipline, confirmed by three separate real-world findings
so far: **verify a tool or API's actual behavior before depending on it, regardless of
what its name or documentation implies.** The three categories below; treat new ones
the same way when they show up.

## 1. Positional argument indexing

Documented, but version-specific, and it has already caused a silent bug: a generated command used the second index to mean "the one argument," and an empty value reached a `gh` call with no error.

**Confirmed baseline** (observed on Claude Code 2.1.273; confidence 9, seen in two separate runs): the first argument is index 0; the full argument string is a separate variable that includes every argument, so it repeats the first; and **substitution replaces every occurrence in a skill body, descriptive prose and injected command text included**. So never type the literal variable names in explanatory prose; say "the first argument" and "the full argument string". Only lines meant to be substituted (headings, injections, code blocks) carry them.

Skip the probe if `claude --version` matches a version listed above. Otherwise:

1. Generate a throwaway skill `.claude/skills/probe-args/SKILL.md` alongside the real ones, which are written against the baseline above. Its body is a single line, `Probe result: $0 / $1 / $2 / $ARGUMENTS`, with no other mention of those names.
2. Tell the person: restart Claude Code, run `/probe-args alpha beta gamma` once, compare with the baseline (expected `alpha / beta / gamma / alpha beta gamma`), then delete the directory. If the result differs, correct the real skills then and record the version here.

The generating session can't run it: a skill can't invoke another skill, and a newly created skills directory isn't watched until restart.

## 2. API/CLI field semantics

A field's name is a claim about its behavior, not a guarantee. Confirmed case:
`gh pr view --json closingIssuesReferences` returned an empty array for a PR whose
linked issue closed correctly anyway — the closure is driven by parsing `closes #N`
out of the PR body text, not a tracked graph relationship the field's name implies.

**The generalized rule:** before a skill depends on a structured field to answer a
factual question (did this close an issue, is this actually merged, does this
relationship exist), either confirm it empirically against a real case first, or fall
back to reading the same information out of the raw text the field is supposedly
derived from — the raw text is what GitHub itself actually acts on.
`references/claude-skills/merged.md` does the latter deliberately: it extracts
`closes #N` from injected title/body/commits rather than trusting a "closing
references" field.

Two corollaries. When a CLI's output contract is undocumented, its installed binary's own embedded schema beats probing, because probing only shows the cases you managed to trigger. And "machine-readable" is not "discriminating": check a candidate field's cardinality against the distinction you need (one field collapsed thirteen error kinds into one value) before building on it.

## 3. Whether a cleanup or side-effecting step actually has an effect

Confirmed case: `git remote prune origin` in a `/merged`-equivalent command ran clean
on every invocation across several real merges, and never deleted anything, because
the precondition it depended on (`delete-branch-on-merge` enabled at the repo level)
was never turned on. A step that runs without erroring is not evidence it worked.

**The generalized rule:** for any step whose entire job is a side effect (delete,
prune, post a comment, close something), verify at least once that its precondition is
actually satisfied and that it actually produced the effect — don't infer success from
the absence of an error. When scaffolding a new project with this kit, check
`references/github-setup.md`'s repo-setting steps (`delete-branch-on-merge` in
particular) actually landed, rather than assuming the `gh repo edit` call that was
supposed to run, did.

## 4. Cost and usage claims

A plausible estimate of the wrong quantity is more dangerous than no estimate, because
it ends the search. Confirmed case: a first pass at reducing token cost estimated doc
size as bytes/4 and produced a number that looked like the problem — reading the
actual transcript usage data showed docs were a small fraction of spend and
conversation growth from re-read context was the real driver. A trim-the-docs-only
response would have cut the smaller half and reported success.

**The generalized rule:** before optimizing for cost or usage, measure the actual
billed quantity from real data (a transcript's usage fields, a session's reported
cost breakdown) rather than estimating from a proxy (byte count, word count, a guess
at "this feels expensive"). If the tooling used to measure might itself double-count
or misattribute (a real case: a usage-report script counted one API response once per
content block, inflating both cost and turn count by roughly 2x), verify the counting
method against the raw data before trusting its output, the same as any other tool.

## When to apply this

Run the argument-indexing probe (§1) whenever generating or regenerating any skill
that uses positional arguments. Apply §2, §3, and §4 as a standing discipline any time
a new skill is written to depend on an external tool's structured output, a claimed
side effect, or a cost/usage claim — they don't need a formal probe step, just the
habit of checking the raw behavior or raw data once before trusting the abstraction
built on top of it.
