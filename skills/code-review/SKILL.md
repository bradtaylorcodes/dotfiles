---
name: code-review
description: Review a branch, PR or uncommitted work with a fresh subagent on the current model, covering bugs, the issue, repo standards and docs. Reports only. Use when the user asks for a review, or when another skill calls for one.
---

A fresh subagent does the review, so nobody grades their own work. You set it up, check what comes back and report it.

Leave everything as it is: files, commits, PR comments and issues. The user decides what happens next.

## 1. Set the scope

By default, review everything that differs from `main` (or the repo's default branch): the branch's commits, uncommitted edits and new files. Fetch first, then compare from where the branch left it, so newer work on `main` stays out:

```sh
git diff $(git merge-base origin/main HEAD)
```

When the user names a different scope, use that instead:

- **"since two commits ago"**: `git diff HEAD~2`, which also includes uncommitted edits
- **"since `<commit, tag or branch>`"**: the same, from that point
- **"just the last commit"**: `git show HEAD`
- **"only what I haven't committed"**: `git diff HEAD`, plus new files
- **a PR**: its own diff against its base branch
- **a file or folder**: the default scope, limited to that path

If their words could mean two different scopes, pick the likelier one and say which. If there is nothing to review, stop and say so.

Find the issue or spec from the user's message, the PR, the commits or the branch name, and read it.

## 2. Send the reviewer

Start one subagent on the model you're running on. Give it:

- the full path of [checks.md](checks.md), to read and follow
- the repo path and the exact diff command, naming any new files the diff leaves out
- the full text of the issue or spec, or a note that there is none

Leave out your own reasoning and any doubts you have about the code, so it forms its own view.

## 3. Check and report

Check each finding against the code yourself. Drop the ones that don't hold up, and say in one line what you dropped and why.

Give the user the report in the format from `checks.md`. Open with what was reviewed and which model reviewed it.
