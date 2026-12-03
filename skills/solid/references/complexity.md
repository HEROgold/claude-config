# Managing complexity

Essential complexity comes from the problem: Discord's rules, the tournament format, the business. Accidental complexity comes from the solution: extra layers, abstractions with one user, workarounds. Keep the first visible and cut the second.

## Detecting it

| Sign | What you see | Usual cause |
| --- | --- | --- |
| Change amplification | One small change edits many files | A concept scattered across modules |
| Cognitive load | Understanding one function needs five other files open | Hidden dependencies, deep call chains, vague names |
| Unknown unknowns | A change breaks something unrelated | Global state, side effects a name doesn't announce |

Count it when you can: "adding a Discord field means editing 3 files" is a finding, "this feels complex" is not.

## Keep it simple

Start with the obvious solution. Add a layer, a protocol or a pattern only when a current requirement needs it. A protocol with one implementation earns its place when it is a test seam or a published extension point, not "for later".

## YAGNI

Build what the current issue asks for. Parameters, hooks and options for a hypothetical second caller are speculative generality: they have to be understood, tested and kept working, and the guess about the future is usually wrong. When the second caller arrives, the change is cheap with tests.

## When to extract duplication

The wrong abstraction costs more than a little duplication.

- Within one module or package: leave the first and second copy. At the third, extract.
- Across packages: at the second copy, move it down a layer so both import it. Two packages each owning a copy of the same type or rule drift apart.
- Before extracting, check the copies change for the same reason. Code that looks the same but changes for different reasons stays separate.

## Separation of concerns

Keep apart: business rules and infrastructure, what (policy) and how (mechanism), input parsing and processing and output. A command handler that parses options, applies the rules, writes the database and formats the reply mixes four concerns. Split it so the rules can be tested without the other three.

## Refactoring decisions

Refactor when:

- the code is in the path of the change you are making,
- it blocks a feature on the issue list,
- it causes bugs.

Leave it when:

- it works and nobody plans to change it,
- it is being replaced or deleted soon,
- there are no tests and adding them costs more than the refactor saves.

Leave each piece of code you touch a little better: one clearer name, one extracted function, one added test. Put larger cleanups in their own PR.

## Simple design, in priority order

1. It passes the tests.
2. It reveals its intent through names and structure.
3. It has no duplication (with the extraction rule above).
4. It has the fewest classes and functions that satisfy 1 to 3.
