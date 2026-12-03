# Object design

Objects are defined by what they are responsible for, not by the data they hold.

## Stereotypes

Name the stereotype of each class. If it fits none, or more than two, it needs splitting.

| Stereotype | Does | Python example |
| --- | --- | --- |
| Information holder | Knows facts | A frozen dataclass, a pydantic model, a table row |
| Structurer | Keeps a set of related objects consistent | A collection class with `add`/`remove` |
| Service provider | Performs one kind of work | A client, a renderer, a parser |
| Coordinator | Runs a workflow across services | A use-case function or class |
| Controller | Decides and delegates | A command handler, a cog |
| Interfacer | Converts between systems | An adapter, a mapper, an API wrapper |

A controller that also holds the domain rules is the most common mix. Move the rules out, and keep the controller to parsing input, calling the domain and replying.

## Tell, don't ask

The object that holds the data makes the decision.

```python
# Asking: the caller reads state, decides, and writes it back.
if account.balance >= amount:
    account.balance -= amount

# Telling: the account decides.
account.withdraw(amount)   # raises InsufficientFunds
```

A service module where most functions take `(session, record)` and set the record's fields is the asking form at module scale. The record is anemic, and every caller can break its rules.

## Aggregates

An aggregate is a cluster of objects changed as one unit. Outside code goes through its root, and the root enforces the rules that span the cluster.

```python
class Bracket:
    def report(self, match: Match, winner: Entry) -> None:
        match.decide(winner)          # the match checks its own phase
        self._advance(match, winner)  # the bracket moves the winner on
```

If code outside the root can set `match.winner_id` directly, the bracket can be left half-updated.

With ORM tables as the data, the root can be a plain class built from `(session, root_row)` that owns the operations. The tables stay information holders.

## Value objects and entities

| | Value object | Entity |
| --- | --- | --- |
| Identity | None: equal when its fields are equal | An ID that survives changes |
| Mutability | Immutable (`@dataclass(frozen=True)`) | Changes through methods |
| Examples | `Money`, `DateRange`, a filter, a snowflake | `User`, `Order`, `Tournament` |

A value object validates in its constructor (`__post_init__`), so an invalid one can't exist.

## Composition over inheritance

Inherit for a real "is a" relationship, a framework base class, or a template method. Otherwise hold the varying part as a field.

```python
@dataclass
class User:
    discount: DiscountPolicy   # a Protocol; swap it rather than subclass User
```

Mixins for orthogonal capabilities (logging, a session) are a reasonable middle ground.

## Law of Demeter

A method calls methods on itself, its parameters, objects it creates and its own fields. A chain like `self.client.cache.guild(id).members` couples the caller to three classes' internals. Give the first object a method that answers the question (`self.client.guild_members(id)`), or inject the object you actually need.

Fluent builders and query DSLs (`select(...).where(...)`) are not violations: every call returns the same kind of object.

## Design by contract

State what a method requires and promises in its docstring, and check the requirement at the boundary.

- Precondition: what must hold before the call (`amount > 0`).
- Postcondition: what holds after it (balance lowered by `amount`, or an exception raised).
- Invariant: what always holds for the object (balance never negative).

Check preconditions at public entry points. Inside, trust them.
