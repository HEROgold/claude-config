---
name: solid
description: SOLID and object design references, with Python examples that apply to any language. Use when designing or splitting classes and modules, refactoring, reviewing a diff or codebase for design problems, deciding where code or a dependency belongs, or writing an issue or spec that adds a feature.
---

# SOLID

Five references. Read the one the task needs, not all five.

| Task | Read |
| --- | --- |
| A class or module does too much, or a change keeps editing the same switch | [solid-principles.md](references/solid-principles.md) |
| Deciding what a class owns, where behaviour lives, value object or entity | [object-design.md](references/object-design.md) |
| Reviewing code and naming what is wrong with it | [code-smells.md](references/code-smells.md) |
| Deciding whether to extract, generalise, refactor or leave it | [complexity.md](references/complexity.md) |
| Package layout, import direction, where infrastructure goes | [architecture.md](references/architecture.md) |

A design review uses all five: name each problem with a smell from code-smells.md, then pick the fix from the reference that smell points to.

## Conventions that override the references

These hold in every reference below. Where a reference seems to say otherwise, this list wins.

- **Project instructions win.** A repo's own skills (an `architecture` or `code-style` skill), `CLAUDE.md` and ADRs decide over these references. Name the conflict when you see one.
- **Errors.** Domain code raises a typed exception (such as `Refused`) for a refusal the caller shows to a user. A transport layer may return errors as values (`Model | NetworkError`) when its callers decide per call. Within one layer, use one style.
- **Thresholds are prompts to look, not limits.** They match ruff's defaults: more than 5 parameters (`PLR0913`), more than 12 branches (`PLR0912`), more than 50 statements (`PLR0915`), complexity above 10 (`C901`). In other languages, use the same numbers even where the linter's defaults differ. The matching lints are clippy `too_many_arguments` and `cognitive_complexity`, eslint `max-params`, `complexity` and `max-statements`, .NET CA1502, `gocyclo`. A function over a threshold gets read. Report it only when reading shows a cost: a second reason to change, a branch per type, or a caller that has to know too much.
- **When to extract shared code.** Across packages, extract at the second copy and move it down a layer. Within one module or package, wait for the third copy.
- **Primitives.** Wrap an ID, token or quantity in a type when two of them could be swapped by mistake, or when the value has rules. A bare `str` for free text is fine.
- **Legacy code being replaced gets no refactor.** Port it, then delete it.

## Reporting a finding

Each finding names: the reference and principle or smell, the file and line, what the code does (with a number where one exists), and the smallest change that fixes it. Mark findings that contradict a deliberate project convention as tensions, not defects.

Adapted from [ramziddin/solid-skills](https://github.com/ramziddin/solid-skills) under the MIT license; see [NOTICE.md](NOTICE.md).
