---
name: minimal-bug-fix
description: Keep a bug fix to the smallest change at the place where the value goes wrong. Use when about to write a bug fix, or when a fix is growing into a refactor, a redesign or a second bug fix.
---

# Minimal bug fix

A bug report names a symptom. The cause is usually one place upstream, where a value is dropped, hardcoded or never passed on. This skill covers where the fix goes and how big it gets. If you can't find the cause by following the value, load a debugging skill first and come back.

## Steps

1. **Trace the value backwards.** Start at the wrong output, such as a label, a JSON field or a log line. Follow it toward its source until you reach the line where it becomes wrong. Done when you can state the root cause in one sentence that names a file and a line.
2. **Look for the right value.** A local variable, property or event upstream may already hold it. Pass that on instead of computing it a second time.
3. **Fix that line.** Change the producer that is wrong, not the consumer that shows the symptom.
4. **Keep callers compiling.** Give a new parameter a default instead of editing every caller, when the language allows it.
5. **Write the test from the requirement**, as the `tests-from-requirements` rule describes. See it fail without the fix and pass with it.
6. **Commit one bug at a time.** A second bug you fix gets its own commit. A bug you leave alone gets a `BUG` marker, as the `comment-markers` rule describes.

## Duplicate values

A fix can make an older field redundant. Two copies of one fact drift apart again, so only one should stay.

- **Private field:** remove it and derive the value where it is needed.
- **Public field:** propose the removal and ask. Other code may read it.

## Ask before

- changing code the trace didn't pass through,
- renaming, moving or reformatting code you aren't fixing,
- adding an abstraction, option or setting,
- removing or changing a public member.

Say what you want to do and why in one sentence, and let the user decide.

## Check before you finish

- Every file in `git diff --stat` lies on the path from the root cause to the symptom, or is a test for it.
- The value has one source of truth, or you asked about the duplicate.
- The project's build and tests ran, and you report the result.
