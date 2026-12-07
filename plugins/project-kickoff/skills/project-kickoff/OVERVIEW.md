# Project Kickoff — what this is, in plain language

This page explains the "Project Kickoff" tool without assuming any technical
background. If you're a developer, the real instructions are in `SKILL.md` and
`references/` — this page is for anyone else who wants to understand what it does.

---

## The problem it solves

Starting a new coding project usually means writing the same handful of planning
documents and setup steps over and over, slightly differently each time, and then
inventing a work routine from scratch. This tool is a template and a routine, built
once, reused every time: describe an idea, and it produces a right-sized set of
planning documents plus a small, consistent set of day-to-day working habits.

It does **not** write your product for you. It organizes the *planning* and the
*process* around building it — the thinking documents, the folder layout, and the
habits for moving work from "idea" to "shipped" — while a person (or Claude, doing the
actual coding work session by session) does the building.

## The two things it does

### 1. Setting up a brand-new project (a one-time thing)

When you describe a project idea, it walks through a short conversation to figure out:

- What the project actually is, and what it deliberately is *not*
- The handful of rules that should settle any disagreement about how to build it
- What's in scope, what's permanently out of scope, and what's being deferred for later
- How you'll know it's actually working

From that conversation, it writes a small set of planning documents — how many depends
on how complex the project is. A weekend hobby project gets almost nothing; a
multi-month app with real complexity gets a fuller set. It doesn't generate the same
seven documents for every project regardless of size — that was a mistake an earlier
version of this tool made, and it's been deliberately designed out.

It also sets up the project's folder structure, a handful of small helper commands
(explained below), and — if the project uses GitHub for tracking work — the labels,
milestones, and templates that keep that organized too. If you want to stay local for now, say so: it still writes every file on your computer and leaves you a checklist of the GitHub steps it skipped, to run once the repository exists.

### 2. The everyday working routine (used continuously afterward)

Once a project exists, there's a small, repeatable rhythm for getting work done:

1. Someone (a person, or Claude on their behalf) picks a piece of work and starts on it
2. It gets built, checked, and turned into a proposed change
3. **A person reviews and approves it** — this step never happens automatically
4. Once approved, the project is brought up to date and cleaned up
5. Repeat for the next piece of work

Every one of those steps has a small helper command behind it (see below), but the
shape of the routine is what matters: nothing gets built without someone deciding it's
worth building, and nothing lands in the project without a person actually approving
it.

## The commands, in plain English

These are short instructions a developer types to trigger each step. You don't need to
type these yourself — they're here so you know what's happening when someone mentions
them.

| Command | What it actually does | Does anything happen automatically? |
|---|---|---|
| Start work on something | Picks up a specific piece of planned work, builds it, checks it against quality rules, and proposes the change for review | No — a person still has to approve the proposed change before anything is finalized |
| Sync up after approval | Once a person has approved a proposed change, brings the project up to date and tidies up the leftover work-in-progress | No — only runs after a human approval already happened |
| Release to production | Proposes moving the approved, tested work out to the live/production version | No — a person still approves and finalizes the release |
| File new work | Turns a rough description of something that needs doing into a properly tracked, well-described task | This one is a judgment call every time — it never files something without being asked to |
| Check the plans | Reviews the project's planning documents for the kinds of small inconsistencies that build up over time, and reports what it finds | Yes, this one can run on its own if asked a general question about project health — but it only reports, it never changes anything without being told to |
| List available commands | Shows what commands exist in this specific project and what each one does | Yes — it's just a read-only summary |

**The pattern to notice:** anything that actually changes the project (starting work,
finalizing it, releasing it, filing new work) requires someone to deliberately trigger
it. Nothing runs on a timer, and nothing merges or ships without a person approving it
first.

## What this does *not* do

Worth being explicit about, since it's easy to assume more automation than exists:

- **It does not write your product's actual features unattended, start to finish,
  with no human check.** A person always reviews and approves the proposed change
  before it becomes part of the real project.
- **It does not decide what to build.** The planning conversation at the start is
  where the actual decisions happen, and it's driven by the person's answers, not
  invented independently.
- **It does not run on a schedule or work through a list of tasks unsupervised.** Each
  piece of work is picked up deliberately, one at a time.
- **It is not a replacement for understanding the project.** The planning documents
  exist so that whoever picks up work next — human or Claude — has the context to make
  good decisions, not so that no one has to think about the project anymore.

## Who's actually in control

At every point where something could go wrong — merging incomplete work, releasing to
production, deleting something — there is a person who has to say yes first. The tool
automates the *repetitive* parts (writing planning documents in a consistent shape,
following the same checklist every time, keeping records of what was decided and why)
so that the *judgment* parts get a person's full attention instead of being buried
under busywork.

## How work items (tickets) are written

Every ticket says why it exists, who it's for, what "done" means in a way that can really fail, what it depends on, and a suggested size and level of care. That's what lets the tool decide, without guessing, which tickets can be built together (ones that depend on each other) and which can be worked through unattended one after another (independent ones). Anything Claude writes into GitHub is marked as written by Claude, and facts are kept apart from opinions with a 1-10 confidence number.

## A running log of lessons learned

Every project this tool sets up also gets a permanent, ongoing notes page — not a task
list, just a place where something genuinely worth remembering gets written down as it
happens: "this assumption turned out to be wrong," "this shortcut isn't safe the way
it looks," that kind of thing. Most entries only matter to that one project. Every so
often, though, one of them turns out to be a lesson about the *tool itself* — something
that would help every future project, not just this one — and those get flagged
separately so they can be folded back into the tool, the same way the mistakes caught
in earlier versions of this tool got fixed here. Right now, folding a lesson back into
the tool is still something a person decides to do on purpose, not something that
happens by itself — and that's deliberate, not a limitation waiting to be removed.

---

*A version of this same tool also exists for use inside a plain chat conversation
(rather than a developer's coding environment), for sketching out the planning
documents when you're not at a computer set up for development work. It produces the
same planning documents, packaged as a downloadable file, ready to hand to a developer
or a coding session to finish setting up.*
