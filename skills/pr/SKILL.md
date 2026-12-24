---
name: pr
description: Write or update a pull request title and body. Use when opening a PR, or when pushing changes that make an open PR's body out of date.
---

The reader is deciding whether to merge, and may not have followed the work. Write so they can decide from the body alone, in plain words, using the project's own terms.

Length follows how much there is to decide, not how much work was done. A small fix gets a few sentences with no headings.

## Title

Imperative, and names the outcome: `Delete a PR's Neon preview branch when it closes`.

## Body

Include a section only when it has something to say, in this order.

**Opening** (always, no heading). What was wrong or missing, then what is different now. Someone who never saw the issue should understand why this PR exists. Link the issue with `Closes #N`.

**`## Before merging`**. Steps the reader has to do: add a secret, run a migration, check a setting.

**`## Changes`**. How it works, when the opening doesn't cover it. Use short prose or bullets.

**`## Departures from the issue`**. Anything built differently from what the issue asked for, or left out. One line each, with the reason.

**`## Evidence`** (always, unless the PR is docs only). Show the behavior before and after.
- Visual change: before and after screenshots, at phone and desktop widths. If you can't attach them, link the preview and name the pages to open.
- Anything else: the output or test that failed before and passes now.
- Give the full test run one line. State plainly anything you did not check.

**`## Risk`**. Only when a revert would not fully undo the change (migrations, deleted data, sent emails), or it affects something the title doesn't suggest. Say what could go wrong and how to recover.

## Keeping it current

The body describes the PR as it stands now. After pushing changes, rewrite the parts they affect instead of appending a history of fixes.
