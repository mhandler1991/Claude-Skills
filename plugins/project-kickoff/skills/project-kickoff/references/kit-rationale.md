# Kit rationale: why project-kickoff is shaped this way

Maintainer history. **Not read during a kickoff**, only when someone asks why, or before changing a template. (A generated project's own reasons live in its `docs/RATIONALE.md`, seeded from `rationale-template.md`.) Every line here used to sit at the top of a template, re-read on every kickoff. A real kickoff measured those reads at roughly 600K cache-read tokens.

## Where the shape came from
- **Tiers.** A uniform seven-doc kit was wrong for small projects. Doc count scales with complexity; the ritual does not.
- **PRD vs ROADMAP.** One changes on a product decision, the other on a phase's status. They had different update triggers.
- **Skills, not commands.** `.claude/commands/` was merged into skills; only skills carry `disable-model-invocation`, which every side-effecting command here needs.
- **Argument indexing.** The first argument is index 0. A first draft used index 1 for "the one argument" and failed silently (an empty value reached a `gh` call). Confirmed baseline and probe: `probe-and-verify.md` section 1.

## The command set
- **No `/ship`.** It held the only prohibition sweep and completion comment, and was never invoked: an issue closed with zero comments. A step is only a gate if it sits on a command that always runs, so `/start` runs through the opened PR. A deprecation banner was not enough: a kept file is still loaded and listed every session (771 tokens measured), so the file was deleted and its reasoning moved here and into R1 / R5.
- **`/merged` rewrites.** (1) Verify `MERGED` through the API, delete with `-D` and the real `headRefName`, read `closes #N` from text. (2) The idempotency check read the PR's comments while the record posts to the issue's. (3) A record cited a follow-up number before the issue existed (right by luck). (4) It posts to the audit log every cycle. (5) History prose trimmed to pointers. (6) First real runs: chained cleanup, retry-once on stale reads, a no-issue-PR fallback, a trust boundary for fetched text, and two missing `gh issue create` grants.
- **`/start` fixes from first real use.** An unquoted glob in an injection aborted the skill on zsh (the macOS default). Prose that named the substitution variables was itself substituted. Both led to the injection rules in the house style.
- **`batch-issues`, not `loop` or `batch`:** both names belong to Claude Code's bundled skills. Its first real use showed it is wrong for issues that build on each other (separate branches off one base conflict), which is why it states an independence requirement.
- **Tickets.** Issues created in one batch carried no ordering though their text implied one, so every bundling decision meant reading every body. Hence Depends on / Blocks, created dependency-first (R11).

## Process lessons about the kit itself
- **Leaks.** Template content inside a generated-file fence must not name `references/...` paths; those exist only in this skill's folder. Found by sweeping, twice. Sweep again after any large edit.
- **Probe flow.** The probe can't run in the session that generates it (a skill can't call a skill; a new skills directory is picked up after restart). So it is generated with the real skills and run once afterward.
- **First real project.** Its audit log produced the findings behind this round: zsh glob abort, GET sent as POST, substitution in prose, wrong named repo carried into 15 places, a settings baseline that was Bash-only (a headless session was denied its only Write and still reported success), and per-session cost audits showing context re-send, not output, dominates cost.
- **Measure, don't estimate.** A byte-count estimate once aimed a whole cost effort at the wrong lever. A usage script once double-counted ~2x (one API response stored as several records).
