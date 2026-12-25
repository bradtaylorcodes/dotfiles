---
name: tdd
description: Build logic or fix a bug test-first, keeping only tests that protect important behavior. Use when the user asks for TDD or tests, or when another skill needs to decide what to test.
---

Every test has to be read, run and updated for as long as it exists. Add one only when it protects something important. Many changes need no new tests, and that is a fine result.

## What earns a test

Keep a test when both are true:

1. **It would hurt if this broke.** Money, lost or exposed data, permissions, the main thing people use the product for, or a rule that's easy to get wrong.
2. **Nothing else would catch it.** Types, the linter, the build and existing tests all miss it, and a person using the app wouldn't notice straight away.

A bug fix follows the same rule. Reproduce the bug first, and keep the reproduction as a test only if it passes both.

These rarely earn one: styling, wording, config, docs, simple reads and writes, code that only passes values along, what the framework or a library already does, and unlikely edge cases. Check them directly by running the thing.

If the repo documents its own testing rules, follow those where they differ.

## Agree on the list

Before writing any, list the behaviors you'd test, one line each with what would go wrong without it. Usually that is zero to three. Name what you're leaving out and how you'll check it instead.

Ask the user to confirm the list. Skip asking when the plan they approved already covers it, or when they've left the work to you; then follow the list and include it in your summary.

## Write them

Take one behavior at a time:

1. Write the test and watch it fail for the reason you expect.
2. Write just enough code to pass it.
3. Move to the next, using what you learned.

- **Test what a caller or user sees**, through the same entry point they use. A test that breaks when the code is reorganized but behaves the same is testing the wrong thing.
- **Get the expected value from somewhere other than the code**: the issue, a worked example, a known answer.
- **Use the real thing** where you can. Fake only what you don't control, such as another company's API, the clock or randomness.
- **Add to or replace an existing test** before writing a new one. Cover variations of one rule in one test.

## Before finishing

Reread each test you added and delete any that no longer passes the two questions, including ones that only helped you along the way. Remove tests this change made redundant. If you notice other low-value tests, mention them and leave them alone.
