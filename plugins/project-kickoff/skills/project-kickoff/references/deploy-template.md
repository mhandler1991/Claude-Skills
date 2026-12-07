# DEPLOY.md template

Only generate this file if tiering question 3 was "yes" — the deploy target has a real
gotcha, especially one that fails *silently*. If deploy is just "push, CI builds,
done," put that one sentence in `README.md` and skip this file.

```markdown
# Deploy — {{PROJECT_NAME}}

> This file exists because {{N}} of this host/target's constraints will silently break
> the app if not handled up front.

---

## 1. Why this target

{{The actual reasons — cost, no server needed, matches a hard requirement — not a
generic "it's easy."}}

---

## 2. The constraints that will silently break something

{{One `###` per constraint. For each: the wrong way, the right way, and what it looks
like when you get it wrong.}}

### {{Constraint name}}

```
{{code showing the wrong config}}   // 🚫
{{code showing the right config}}   // ✅
```

{{What it looks like broken.}}

---

## 3. The deploy workflow (if there's a CI config worth documenting)

{{The actual CI/CD file or its key steps, with a one-line note on why any non-obvious
step exists.}}

---

## 4. What this doesn't solve

{{Any gap the hosting choice leaves open. State the current standing, don't promise a
future fix that isn't planned.}}

---

## 5. Checklist before the first deploy

- [ ] {{...}}

## 6. Checklist after every deploy

- [ ] {{...}}
```
