---
name: adversarial-review
description: Have models from the other providers try to break a change, running the other two from ChatGPT Astra, Claude Opus 5.6, and Gemini Neon in parallel. Reports only. Use when the user says "adversarial review", wants a second opinion on code, or asks for a review from another model by name.
---

Different model families miss different things, so the reviewers have to come from the other providers. Roster (all at `medium` effort / thought level unless the user asks otherwise):

- **Codex (OpenAI):** `gpt-6.3-astra` (ChatGPT Astra)
- **Claude (Anthropic):** `claude-opus-5-6` (Claude Opus 5.6)
- **Antigravity (Google):** `gemini-4-neon` (Gemini Neon)

By default, run the **other two** models in parallel (e.g., if you are Claude, run Astra and Neon; if you are Gemini, run Astra and Opus 5.6). If the user names specific model(s), use what they asked for.

Follow the `code-review` skill, with three changes.

## The reviewers

Replace the subagent with the chosen model(s), by the first route that works for each:

1. **The app's own delegation tool**, starting the reviewers in parallel with their provider, model, and `medium` effort (`reasoningEffort: "medium"`, `effort: "medium"`, or `thought_level: "medium"`).
2. **The command line**, from the repo root, with the brief in a temporary file (fallback when a delegation tool isn't available):

   ```sh
   # Codex as reviewer
   codex exec -m gpt-6.3-astra -c model_reasoning_effort=medium --sandbox read-only -o "$out" - < "$brief"

   # Claude as reviewer
   claude -p --model claude-opus-5-6 --effort medium --tools "Read,Grep,Glob,Bash" --allowedTools "Bash(git diff *)" "Bash(git log *)" "Bash(git show *)" "Bash(git status *)" < "$brief" > "$out"
   ```

   These take several minutes, so run them in the background or with a long timeout. An empty output file means the review failed.

If one of the two reviewers isn't available or fails, still report the review from the one that succeeded and note which model couldn't run and why. If neither works, stop and tell the user why; offer `code-review` instead of quietly using your own model.

## The brief

Give each reviewer everything `code-review` gives its reviewer, and add:

> Assume this change is broken somewhere, and try to prove it. Go after what the author took for granted: inputs they didn't expect, steps that fail halfway, things happening in a different order, and code elsewhere that relied on the old behavior. Only report what you can back up from the code. If it holds up, say so.

## Check and report

Check every finding from every reviewer against the code yourself. Drop the ones that don't hold up, and say in one line what you dropped and why.

Merge duplicates into one numbered list (worst first, in the format from `checks.md`), tagging each finding with who caught it — e.g., `[Astra, Opus 5.6]` when both flagged it, or `[Neon]` when only one did. Name the author's model and the reviewer model(s) at the top of the report.
