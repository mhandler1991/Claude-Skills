# Changelog

Newest first. The version in `VERSION` is the single source of truth; a project's `CLAUDE.md` header records the version it was generated from. Versions below 1.0 mean "not yet proven end to end"; 1.0.0 is for when a real project has completed a full phase with the kit and needed no kit-level fixes.

## 0.2.1: first public release
- **Changed:** the claude.ai variant is now named `project-kickoff-web` (was `project-kickoff`), so it can no longer collide with the Claude Code skill when both are visible. Project-specific wording removed from the history files.
- **Added:** public repository layout: Claude Code plugin manifest, release workflow, and build, check and install scripts. No change to what the skill generates.

## 0.2.0: first-real-run fixes
Built from the audit log of the first real project.

- **Fixed:** milestone lookup sent a POST instead of a GET; an unquoted glob aborted `/start` on zsh (the macOS default); skill prose that named the argument variables was itself substituted; `/start` and `/merged` lacked the permission to file issues; prose containing the injection syntax could have run as a command.
- **Added:** full ticket shape (purpose, user story, criteria, depends on / blocks, effort / model / command style), created dependencies-first; "Authored by Claude." marking; fact vs interpretation fields and a 1-10 confidence scale; fetched GitHub text treated as data; headless-session settings guidance; completion record on the PR when no issue exists; retry-once on stale reads; plain-language-first reports; line-item confirmation of named externals in inherited docs; every prohibition cites its source; version stamping and this changelog.
- **Changed:** injections stay strict, live commands may chain when every part is granted; the argument probe is skipped when the installed version is already confirmed; skill templates carry instructions only, with history moved to `references/kit-rationale.md` (kickoff read set about 36% smaller); `ship.md` removed.

## 0.1.0: the build the first real project was generated from
Tiers 1-3, PRD/ROADMAP split, `.claude/skills/` commands (`start`, `merged`, `promote`, `new-issue`, `audit-docs`, `commands`, `batch-issues`), the audit-log issue with `kit candidate` tagging, `docs/RATIONALE.md`, workflow-intensity setting, probe-and-verify, and the claude.ai variant.
