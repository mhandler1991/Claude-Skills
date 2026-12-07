# Claude-Skills

Claude Code skills by Maxwell Handler, published as a plugin marketplace. Each skill is its own plugin, installed and versioned separately.

| Skill | What it does |
| :- | :- |
| [`project-kickoff`](plugins/project-kickoff) | Sets up a new project: a right-sized doc set (PRD, ROADMAP, CLAUDE.md and more), repo scaffolding, GitHub setup, slash commands. |

Status: version 0.x. Built from one real project's audit log and not yet proven end to end. Please report rough edges.

## Install

Pick **one** route per machine; two routes give you two copies of the skill.

### Claude Code, as a plugin (recommended)

In a Claude Code session (2.1.275 or later):

```
/plugin install project-kickoff --marketplace mhandler1991/Claude-Skills
```

Or from your shell, in two steps:

```bash
claude plugin marketplace add mhandler1991/Claude-Skills
claude plugin install project-kickoff@mhandler1991-skills
```

Notes:
- **No GitHub SSH key on this machine?** Set `CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1` in your environment before installing or updating from inside a session. Without it those can fail.
- **Updates:** `claude plugin update project-kickoff@mhandler1991-skills`. Auto-update is off by default for third-party marketplaces; turn it on in `/plugin`, under Marketplaces.
- Plugin skills are namespaced, so the explicit command is `/project-kickoff:project-kickoff`.

### Claude Code, from a zip (macOS)

1. On the [Releases page](https://github.com/mhandler1991/Claude-Skills/releases), open the newest `project-kickoff` release and download `project-kickoff-claude-code-<version>.zip` and `update-project-kickoff.sh` into `~/Downloads`.
2. Run `bash ~/Downloads/update-project-kickoff.sh`. It installs to `~/.claude/skills/project-kickoff`, keeps a timestamped backup of any older version, and prints a rollback command.
3. Restart Claude Code. `--status` shows installed and downloaded versions.

### claude.ai (no live repo access)

Download `project-kickoff-web-<version>.skill` from the same release and upload it in your claude.ai skills settings. It writes files into the conversation and gives you a setup script to run yourself, because claude.ai cannot run git or `gh`.

## Feedback

Open an issue with the **Feedback or finding** form. Keep the fact (what you saw) separate from your interpretation (why), and give the interpretation a 1 to 10 confidence.

## Working on this repo

```
.claude-plugin/marketplace.json     the catalog: one entry per plugin
plugins/<name>/
  .claude-plugin/plugin.json        name, version (the only place the version is set)
  skills/<name>/SKILL.md            the skill; this folder is what gets zipped
  claude-ai/SKILL.md                optional claude.ai variant (name must be <name>-web)
  scripts/update-<name>.sh          optional installer attached to releases
scripts/public-plugins.txt          allowlist: the only plugin folders allowed in this repo
scripts/check.sh                    run before every commit
scripts/build.sh <name>             writes dist/ zips for one plugin
```

**Release a plugin.** Bump `version` in its `plugin.json` and `VERSION`, add a top entry to its `CHANGELOG.md`, run `bash scripts/check.sh`, merge to `main`, then from the repo root run `claude plugin tag plugins/<name> --push`. That creates a tag like `project-kickoff--v0.2.1`, and the Release workflow builds and publishes the packages.

**Add a skill.** Create `plugins/<new-name>/` with a `plugin.json` and `skills/<new-name>/SKILL.md` (name must equal the folder), then add an entry to `.claude-plugin/marketplace.json` with `"source": "./plugins/<new-name>"` and the same `name`, and add one line with `<new-name>` to `scripts/public-plugins.txt`. Run `bash scripts/check.sh`; it fails if a plugin folder or marketplace entry is not on the allowlist. Never rename a published plugin; use `displayName` for a different label.

## License

MIT. See [LICENSE](LICENSE).
