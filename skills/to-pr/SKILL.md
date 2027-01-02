---
name: to-pr
description: Take work from wherever it is now to a pull request that's ready for the user to merge. Only when the user asks for it by name.
disable-model-invocation: true
---

The user has handed this over and may be away. Being called is permission to commit, push this branch and open its PR. **Merging is always the user's**, including turning on auto-merge or joining a merge queue.

What the user says when calling this overrides any step, such as "don't watch CI" or "one review round".

Make the ordinary decisions yourself and report them at the end. Stop and ask only when a choice is truly the user's: it changes what they asked for, can't be undone, costs money or needs access you don't have.

## 1. Find the starting point

Look at the branch, uncommitted work, and any open PR. Start from the first step that isn't done. If uncommitted work seems unrelated, leave it out and say so.

- **Not built yet:** run the `implement` skill, deciding for yourself what to test.
- **Built, but not proven:** do `implement`'s "Prove it" step and commit.

## 2. Review it with other models

Run the `adversarial-review` skill, then handle the findings by the rules in `implement`'s "Review it" step.

Run another round only if you fixed a **must fix**. Re-run only the reviewer(s) that raised a must fix, as fresh reviewers, and tell each what was fixed and what you rejected, with your evidence. Stop after three rounds.

Stop and ask the user if a must fix is still open after the last round, or if review fixes are making the change much bigger than what was asked for.

If no other model is available, use `code-review` and say so in the handoff.

## 3. Open the PR

Bring in the latest base branch, resolve conflicts, and rerun the checks if anything came in. Push, and write the title and body with the `pr` skill.

Open it ready for review. If a PR already exists, update it, and leave a draft as a draft.

## 4. Watch it

Wait for CI and review comments with the app's PR watcher if it has one, otherwise `gh pr checks --watch`. If the repo has no checks, say so and move on.

- **Failed check:** read the log and find the cause. Fix it if this change caused it. Rerun it once if it looks random. If it also fails on the base branch, report it.
- **Review comment:** check it against the code first. Fix what's valid. Leave the rest for your handoff, without replying on the user's behalf.

After pushing a fix, update the PR body if it's out of date and wait again. If the same check fails after two attempts at fixing it, stop and explain.

## 5. Hand it over

Confirm on GitHub that the PR is open, has no conflicts and its checks pass on the latest commit. Then stop watching and tell the user:

- the PR link, and whether it's **ready to merge** or what's blocking it
- anything they have to do before or after merging
- how it was proven, and the tests kept, if any
- review rounds, and findings you rejected with the reason
- decisions you made for them
