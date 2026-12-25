---
name: implement
description: Build an issue, spec or agreed plan, then check, review and commit it on a branch without pushing. Use when the user asks to implement one of these.
---

Work through the steps in order. What the user says when calling this overrides any step, such as "skip the review" or "don't commit".

## 1. Understand it

Read the issue or plan and the code it touches. Issues and docs can be out of date, so compare them with the code before relying on them.

If a decision is missing that would change what gets built, ask before starting. If several are missing, suggest `grill`. Settle small choices yourself and mention them at the end.

Check for uncommitted work that isn't part of this and keep it out of your commits. If you're on the default branch, make a new branch.

## 2. Build it

Make the smallest change that fully does what was asked. Follow the patterns already in the code. Leave unrelated problems alone and mention them at the end.

Build logic and bug fixes with the `tdd` skill's red-green cycles. Type-check and run the related tests as you go. Leave its "Cut back" step until the work is proven.

## 3. Prove it

Run the repo's full set of checks once. Then use the change the way a person would: open the page, call the endpoint, run the command. For a bug, show it happening before and gone after.

If something can't be checked, say so. If a check was already failing before you started, say that too.

Then do `tdd`'s "Cut back" step, and make sure what's left still passes.

## 4. Review it

Commit, then run the `code-review` skill. It only reports, so the fixes are yours to make:

- Fix every valid **must fix**, with the smallest change that solves it.
- Fix an **optional** one only when it makes the code simpler or safer at little cost.
- Add a test a reviewer asks for only if it would survive `tdd`'s "Cut back" step.

Rerun the checks the fixes affect, and commit.

## 5. Hand it back

Stop here without pushing. Tell the user, briefly:

- what works now, and how you proved it
- the tests you kept and what each protects, and roughly how many you deleted
- anything built differently from the issue, and choices you made
- findings you didn't fix, and why
