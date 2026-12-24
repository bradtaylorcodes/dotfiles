---
name: code-review
description: Review a branch, PR or uncommitted work with a fresh subagent on the current model, covering bugs, the issue, repo standards and docs. Reports only. Use when the user asks for a review, or when another skill calls for one.
---

A fresh subagent does the review, so nobody grades their own work. You set it up, check what comes back and report it.

Leave everything as it is: files, commits, PR comments and issues. The user decides what happens next.

## 1. Set the scope

Use what the user named. Otherwise review everything since the branch left the default branch, including uncommitted and new files. If there is nothing to review, stop and say so.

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
