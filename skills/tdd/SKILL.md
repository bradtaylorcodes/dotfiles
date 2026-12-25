---
name: tdd
description: Build logic or fix a bug test-first with red-green cycles, then delete the tests that aren't worth keeping. Use when the user asks for TDD or tests, or when another skill is building something.
---

Tests do two jobs here. While you build, they drive the work and prove each step, so write as many as help. Afterwards, each one left behind has to be read, run and updated for as long as it exists, so keep only the few that protect something important.

## 1. Plan the behaviors

List the behaviors to build test-first, one line each, and mark the ones you expect to keep. Ask the user to confirm the list, unless the plan they approved already covers it or they've left the work to you.

Styling, wording, config and docs don't need a cycle. Check those by running the thing.

If the repo documents its own testing rules, follow those where they differ from this skill.

## 2. Red, green

Take one behavior at a time. For a bug, the first test reproduces it.

1. **Red.** Write one test and watch it fail for the reason you expect.
2. **Green.** Write just enough code to pass it.
3. Move to the next, using what you learned. Don't write the tests in a batch up front.

- **Test what a caller or user sees**, through the same entry point they use. A test that breaks when the code is reorganized but behaves the same is testing the wrong thing.
- **Get the expected value from somewhere other than the code**: the issue, a worked example, a known answer.
- **Use the real thing** where you can. Fake only what you don't control, such as another company's API, the clock or randomness.

## 3. Cut back

Once everything is built and the full set passes, go through every test you added. Keep it only when both are true:

1. **It would hurt if this broke.** Money, lost or exposed data, permissions, the main thing people use the product for, or a rule that's easy to get wrong.
2. **Nothing else would catch it.** Types, the linter, the build and the other tests all miss it, and a person using the app wouldn't notice straight away.

Delete the rest, including a bug's reproduction if it doesn't pass both. Expect to delete most of them, and sometimes all. Combine kept tests that cover variations of one rule, and fold them into an existing test file where one fits.

Remove older tests only if this change made them redundant. If you notice other low-value ones, mention them and leave them alone.

Run what's left, and clean up helpers and fixtures nothing uses anymore. Cut back before committing, so the deleted tests never reach the repo's history. Tell the user which tests you kept and what each protects, and roughly how many you deleted.
