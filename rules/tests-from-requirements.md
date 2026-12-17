---
paths:
  - "**/{test,tests,__tests__,spec}/**/*.{py,ts,tsx,js,jsx,mjs,cjs,rs,go,cs,lua}"
  - "**/{test_*,*_test,conftest}.py"
  - "**/*.{test,spec}.{ts,tsx,js,jsx,mjs,cjs}"
  - "**/*_test.go"
  - "**/*.Tests/**/*.cs"
  - "**/*Tests.cs"
---

# Tests come from requirements

A test states what the code should do. Take the expected value from the requirement, issue or spec, never from the code's current output. When a test fails, find out which side is wrong before you change either. If no source says what is correct, ask.

## Cover the known case and the concept

A requirement is strict and concrete: "orders of 100 or more get 10% off". Read two things from it, and test both.

- **The known case.** The exact numbers the requirement names, including its limit. A fixed test makes sure they are checked on every run.
- **The concept.** The general capability behind the numbers, here taking a percentage off an order that reaches a threshold. A property-based test varies every input and finds the surrounding cases nobody wrote down.

Find the property-based testing library for the project's language. If the project doesn't have one yet, ask before adding it. When a property fails, add the shrunk input as a fixed test.

## Example

```text
# Requirement: orders of 100 or more get 10% off.

# Bad: the expected value was copied from a run. The code uses > instead of >=,
# so this test protects the bug.
test "order total":
    expect total(order = 100, threshold = 100, percent = 10) == 100

# Bad: takes the expected value from the production code, so both can be wrong together.
property "discount":
    for any order, threshold, percent:
        expect total(order, threshold, percent) == order - discount_for(order, threshold, percent)

# Good: the known case, with values worked out from the requirement on both sides of the limit.
test "orders of 100 or more get 10% off":
    expect total(order = 100, threshold = 100, percent = 10) == 90
    expect total(order = 99,  threshold = 100, percent = 10) == 99

# Good: the concept, with every input varied.
property "an order at or above the threshold gets the percentage off":
    for any threshold > 0, percent in 0..100, order >= threshold:
        expect total(order, threshold, percent) == order * (100 - percent) / 100

# Good: the limit gets its own property, because random inputs rarely hit it.
property "an order exactly at the threshold gets the percentage off":
    for any threshold > 0, percent in 0..100:
        expect total(threshold, threshold, percent) == threshold * (100 - percent) / 100

property "an order below the threshold pays full price":
    for any threshold > 0, percent in 0..100, 0 <= order < threshold:
        expect total(order, threshold, percent) == order
```
