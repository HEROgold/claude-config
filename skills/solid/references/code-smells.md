# Code smells

A smell is a sign that a design may be wrong. Confirm each one by reading the code before reporting it. The thresholds are ruff's defaults (see the skill's conventions); crossing one means "read this", not "fix this".

## Catalog

| Smell | Sign | Usual fix |
| --- | --- | --- |
| Long function | Over 50 statements, or mixed levels of abstraction | Extract functions named after each step |
| Large class | Methods fall into more than one group of reasons to change | Extract class per group |
| Long parameter list | Over 5 parameters, often with a `# noqa: PLR0913` | Parameter object (a frozen dataclass) |
| Data clump | The same 2 to 4 values travel together through many signatures | A class that holds them, with the operations that use them |
| Primitive obsession | IDs, money or tokens as `int`/`str`, two of them swappable | A value type (`NewType` or a frozen dataclass) |
| Switch on type | `isinstance` or `match` over kinds, repeated or growing | Polymorphism, a registry, or a table |
| Flag argument | A `bool` parameter that picks between two behaviours | Two functions with names |
| Refused bequest | A subclass ignores or stubs out what it inherits | Delegation instead of inheritance |
| Divergent change | One class is edited for unrelated reasons | Split by reason |
| Shotgun surgery | One change edits many files | Move the scattered pieces together |
| Duplicate code | The same logic in several places | Extract it (see complexity.md for when) |
| Dead code | Unused or unreachable code | Delete it |
| Speculative generality | Hooks, parameters or protocols with one user and no plan for a second | Inline it |
| Lazy class | A class that adds nothing over what it wraps | Inline it |
| Middle man | Most methods just forward to one field | Expose the field, generate the forwarding, or inline |
| Feature envy | A method reads another object's fields more than its own | Move it to that object |
| Inappropriate intimacy | A class reaches into another's private state or back-references its owner | Give the owner a method, or move the state |
| Message chain | `a.b.c.d()` | A method on `a` that answers the question |
| Hidden global | State set by a constructor or import that other instances share | Pass it explicitly |

## Python-specific signs

- `# noqa` comments for `PLR0913`, `PLR0912` or `C901`: each one is a smell someone chose to keep. Check that the reason still holds.
- Many `isinstance` calls in one function: a switch on type.
- A `dict[str, object]` passed between functions (template contexts, payloads): a missing class.
- A module of functions that all take the same first two parameters: a data clump, and often a missing class.
- `cast(...)` to get past the type checker: often a design that the types can't express.

## Before fixing a smell

1. Confirm it costs something: a real change that it made harder, or a bug it hid.
2. Check the code is covered by tests. Add them first if not.
3. Refactor in small steps, keeping tests green.
4. Leave code that is about to be deleted alone.
