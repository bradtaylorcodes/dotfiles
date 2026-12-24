---
name: grill
description: Interview the user about a plan, issue or idea until every decision is settled, before any building starts. Use when the user says "grill", wants a plan stress-tested, or wants to be sure you're both on the same page.
---

Look things up before asking. Read the issue, the code and the docs it depends on. Facts are yours to find; decisions are the user's to make.

Docs, issues and PRDs record what was true when they were written. Before relying on one, compare it with the code. Where they disagree, tell the user and ask which is right.

## Rounds

Ask in rounds. A round holds the decisions that can be made now; anything that depends on an open answer waits for a later round.

Ask only when a different answer would change what gets built and the user could reasonably choose it. List the smaller choices under **Assuming**, one line each, so the user can object.

Put the decisions that are costliest to get wrong first, with at most five questions in a round. Number them continuously across rounds, so Q6 always means one thing.

```
**Q1. <the decision, as a question>**
<What it affects, in a sentence or two. Options as a, b, c if there are several.>
**Recommend:** <your answer, and the reason>
```

Word each question so "yes" accepts the recommendation. Write for someone who hasn't read the code: say what each option means for the result, and explain a technical term where it first appears.

Challenge the plan as well as filling its gaps. When it conflicts with the code, an earlier decision or itself, say so. Test unclear rules with a concrete example.

## Finishing

When no decisions are left, write the agreed plan, including the assumptions, short enough to check in a minute. Wait for a clear go-ahead before building.
