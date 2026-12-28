# skills

My agent skills, one directory per skill: `<name>/SKILL.md`. This is the only
place to edit them; Claude Code and Codex both read them through symlinks.

After adding, renaming or removing a skill, relink:

```sh
stow -R -t ~/.claude/skills skills
stow -R -t ~/.agents/skills skills
```

Edits to an existing skill are live without relinking.

If Stow reports a conflict, something else (usually an installed third-party
skill) already has that name in the target. Remove that copy, then relink.

## Sources

Skills here are written by me unless marked as copied. When one borrows from
someone else's, note it. `LICENSE-mattpocock` covers the ones copied from Matt
Pocock.

| Skill   | Source                                                  |
| ------- | ------------------------------------------------------- |
| `herdr` | Vendored unmodified from `herdr --skill`; don't edit it |
| `pr`    | Before/after evidence and risk from Matt Pocock's `pr`   |
| `grill` | Rounds and recommended answers from Matt Pocock's `grilling` |
| `grill-with-docs` | Glossary and ADR ideas from Matt Pocock's `domain-modeling` |
| `code-review` | Separate issue and standards checks from Matt Pocock's `code-review` |
| `adversarial-review` | Reviewing with the other company's model from poteto's `adversarial-review` |
| `tdd` | One failing test at a time and testing through public entry points from Matt Pocock's `tdd` |
| `implement` | Build, review, commit flow from Matt Pocock's `implement` |
| `to-pr` | Stopping before the merge, capped review rounds and PR watching from Theo's `tstack` |
| `unslop` | List of AI writing habits from poteto's `unslop` |
| `teach` | Copied unmodified from `mattpocock/skills` 1.3.1 |
| `prototype` | Copied unmodified from `mattpocock/skills` 1.3.1 |
| `writing-for-agents` | Copied unmodified from `mattpocock/skills` 1.3.1 |
| `codebase-design` | Copied unmodified from `mattpocock/skills` 1.3.1 |
| `improve-codebase-architecture` | Copied from `mattpocock/skills` 1.3.1, using my `grill-with-docs` in place of his `grilling` and `domain-modeling` |
