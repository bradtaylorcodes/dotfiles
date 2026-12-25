---
name: grill-with-docs
description: Run a grill session that also records what gets settled in the project's glossary and ADRs. Use when the user asks to grill with docs, or to update the glossary or ADRs while planning.
---

Load the `grill` skill and follow it. As decisions settle, keep the project's docs true using the rules below.

Terms go in `GLOSSARY.md` at the repo root and decisions in `docs/adr/NNNN-title.md`, unless the repo already keeps them elsewhere. Create either one when there is a first entry to write.

## Glossary

Use its terms, and add or correct one as soon as it's settled. An entry says what a word means in this project, in a sentence or two, and lists the words to avoid for it:

```
**Listing**:
A Place, Service or Event shown to visitors.
_Avoid_: Item, post, entry
```

Mark a term `_Planned_` until the code has it, and remove the mark once it does.

## ADRs

Offer one for a decision that is hard to reverse, would surprise a later reader, and had real alternatives. Write a title and a paragraph or so: the decision and the reason. Leave names, paths, settings and page behavior to the code, where they stay current.

## Replace, don't pile up

When a decision changes, search the glossary, ADRs, PRD and open issues for the old one. Correct the docs in the same change: rewrite an ADR whose details moved on, and mark one `Superseded by ADR-NNNN` when its decision no longer holds. List the affected issues for the user, and edit them only if they agree.

## Finishing

Include the docs you changed in the agreed plan, so the user can check them too.
