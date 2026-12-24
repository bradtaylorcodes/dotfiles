---
name: adversarial-review
description: Have a model from the other company try to break a change, with Codex reviewing Claude's work and Claude reviewing Codex's. Reports only. Use when the user says "adversarial review", wants a second opinion on code, or asks for a review from the other model by name.
---

Different models miss different things, so the reviewer has to be from the other company. If you are Claude, use Codex. If you are Codex, use Claude. Use the model the user named, or that tool's default.

Follow the `code-review` skill, with two changes.

## The reviewer

Replace the subagent with the other model, by the first route that works:

1. **The app's own delegation tool**, when it can start an agent from the other provider.
2. **The command line**, from the repo root, with the brief in a temporary file:

   ```sh
   # Codex as reviewer
   codex exec --sandbox read-only -o "$out" - < "$brief"

   # Claude as reviewer
   claude -p --tools "Read,Grep,Glob,Bash" --allowedTools "Bash(git diff *)" "Bash(git log *)" "Bash(git show *)" "Bash(git status *)" < "$brief" > "$out"
   ```

   These take several minutes, so run them in the background or with a long timeout. An empty output file means the review failed.

If neither works, stop and tell the user why. Offer `code-review` instead of quietly using your own model.

## The brief

Give it everything `code-review` gives its reviewer, and add:

> Assume this change is broken somewhere, and try to prove it. Go after what the author took for granted: inputs they didn't expect, steps that fail halfway, things happening in a different order, and code elsewhere that relied on the old behavior. Only report what you can back up from the code. If it holds up, say so.

Name both the author's model and the reviewer's at the top of the report.
