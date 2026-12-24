---
name: code-review
description: Review a branch, PR or uncommitted work for bugs, match with the issue, repo standards and docs the change made untrue. Reports only. Use when the user asks for a review, or when another skill calls for one.
---

Report what you find and leave everything as it is: files, commits, PR comments and issues. The user decides what happens next. Running tests and read-only commands is fine.

If you wrote the code in this session, give the review to one fresh subagent, because you'll read your own code as you meant it. Pass it this skill, the diff command and the issue, and leave out your reasoning. Check its findings yourself before reporting them.

## What to review

Use what the user named. Otherwise review everything since the branch left the default branch, including uncommitted and new files. Say which it was. If there is nothing to review, stop and say so.

Find the issue or spec from the user's message, the PR, the commits or the branch name. If there is none, skip that check and say so.

Read the code around the diff, not only the changed lines: callers, the data it touches, and the tests.

## Checks

Make each check a separate pass over the whole diff, so a problem in one doesn't hide a problem in another.

1. **Bugs.** Look for inputs or states that give a wrong result, lose data, expose something private or crash. Follow deletes, empty values, failures partway through, repeated or simultaneous runs, and existing callers.
2. **Issue.** Look for anything asked for that is missing, partial or different, and anything added that wasn't asked for. Quote the line from the issue.
3. **Standards.** Look for breaks with what the repo documents, citing the rule. Then look for code that will be hard to change: unclear names, duplicated logic, abstraction nothing needs yet. Leave out what the linter, formatter or type checker already catches.
4. **Docs.** Look for anything this change made untrue in the README, agent instructions, glossary, ADRs or PRD. That includes terms still marked `_Planned_` that now exist.

## Before reporting

Try to prove each finding wrong. Trace the code, or run it when that is cheap. Drop what doesn't hold up. If you can't settle one, report it as **unconfirmed** and say what would settle it.

## Report

Start with the verdict in a sentence: ready to merge, or what has to change first. Then list the findings in one numbered list, worst first:

```
1. **<What goes wrong, in plain words>** (bug, must fix) `path/file.ts:42`
   <When it happens and what the user would see.>
   **Fix:** <the smallest change that solves it>
```

Mark each one **must fix** or **optional**. Must fix means wrong behavior, a missed requirement or a broken documented rule.

End with one line on what you ran and what you couldn't check. If a check found nothing, say so in that line. A short review of good code is a good review.
