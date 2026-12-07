# DATA-MODEL.md template

Only generate this if tiering question 2 was "yes" — there's a schema, save format, or
user-authored content format that something else depends on staying stable.

```markdown
# Data model — {{PROJECT_NAME}}

> The {{format name}} schema and how to author it. A format is a contract whatever
> depends on it relies on — changing it casually breaks people's data.

---

## 1. {{The envelope / top-level shape}}

{{The outermost structure with a worked example. Required vs. optional fields in a
table.}}

---

## 2. Enums (if the schema has any)

{{Table of every constrained field and its allowed values. Worth calling out explicitly
if this project's content will ever be authored with AI help: an enum is a list you can
paste into a prompt, which is most of why AI-authoring a valid file works at all.}}

---

## 3-N. {{Each content type / record type}}

{{One `##` per distinct shape in the schema, each with a worked JSON/data example and
notes on what's optional and why.}}

---

## Extension mechanism (if the format supports layering — plugins/packs/mods)

{{The operations available (add / extend / override, or this project's equivalent) and
which ones can collide. Namespacing rule if ids need to avoid collision across sources.}}

---

## Validation

### Security (if content ever comes from outside this codebase)

{{Whitelist fields, reject unknown keys, cap lengths, no expression evaluation, no
`innerHTML`-equivalent rendering of untrusted text.}}

### Repair

{{Design the error format to be pasted back into an AI: path, expectation, actual value
— not a vague "invalid format" message.}}

```
3 problems in "{{example}}":
  {{field.path}} — expected {{X}} — got {{Y}}
  {{field.path}} — missing required field: {{name}}
```

---

## Authoring (if humans, or an AI on a human's behalf, will hand-write this format)

{{A short prompt template for generating a valid file with AI assistance. Point at the
schema file and list the hard constraints (exact enums, no formulas/scripting, no
copied text the author doesn't have rights to, if applicable) up front.}}

---

## Persisted records (if applicable — e.g. a save file, an export format)

{{The saved/exported shape, worked example, and an explicit note on what's *never*
stored because it's always derived.}}
```
