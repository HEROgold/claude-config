# SOLID principles

Each principle has a question to ask, the sign that it is broken, and the usual fix. The principles also apply to packages: read "class" as "module" or "package" where it fits.

| Principle | Question | Red flag |
| --- | --- | --- |
| Single responsibility | Does it have one reason to change? | Describing it needs "and" |
| Open/closed | Can I add a case without editing existing code? | An `if`/`match` chain over types or kinds |
| Liskov substitution | Can every subtype stand in for its base? | Callers check `isinstance` before using it |
| Interface segregation | Does every implementer need every method? | Methods documented as no-ops or `NotImplementedError` |
| Dependency inversion | Does high-level code depend on an abstraction? | Business logic builds its own client, session or engine |

## Single responsibility

A class has one reason to change: one stakeholder or one kind of requirement drives its edits. If two kinds of change (persistence and presentation, sign-ups and match scoring) land in the same class, split it.

```python
# Two reasons to change: the order rules and the invoice layout.
class Order:
    def total(self) -> Money: ...
    def render_invoice(self) -> str: ...

# One each.
class Order:
    def total(self) -> Money: ...

class InvoiceRenderer:
    def render(self, order: Order) -> str: ...
```

How to check: list the methods and group them by the requirement that would edit them. More than one group is more than one responsibility. A large class with one group is fine.

## Open/closed

New behaviour arrives as new code, not as an edit to tested code. The common Python forms:

- A `Protocol` and one class per case.
- A registry filled by `__init_subclass__` or a decorator, so defining the case registers it.
- A table (dict or state machine) that maps a key to behaviour.

```python
class Shipping(Protocol):
    def cost(self, order_value: Money) -> Money: ...

@dataclass(frozen=True)
class Standard:
    def cost(self, order_value: Money) -> Money:
        return Money(0) if order_value >= Money(50) else Money(5)

@dataclass(frozen=True)
class Express:
    def cost(self, order_value: Money) -> Money:
        return Money(15)
```

A closed enum is fine for a fixed set (Discord's channel types). When other modules need to add members, it is the wrong tool: use a registry instead.

## Liskov substitution

A subtype keeps its base's contract: it accepts at least what the base accepts, returns at most what the base promises, and raises nothing new. Narrowing a return type (`Iterator[Role] | None` to `Iterator[Role]`) is allowed. Widening it, or raising where the base returned, is not.

How to check: find callers that test the concrete type before calling. Each one is a place where a subtype broke the contract.

## Interface segregation

A protocol lists only what every caller needs. If some implementers make a method a no-op, return `self`, or raise `NotImplementedError`, split that method into its own protocol. Callers that need it check for it.

```python
class Resolver(Protocol):
    async def resolve(self, partial: Partial[T]) -> T: ...

class EventFed(Protocol):
    def feed(self, event: str, payload: object) -> None: ...

# The caller checks: if isinstance(resolver, EventFed): resolver.feed(...)
```

A generated class with hundreds of methods breaks this too: a caller that uses three depends on all of them. Group generated methods by resource.

## Dependency inversion

High-level code takes its collaborators as parameters typed by a protocol. The composition root (`main`, an app factory, a test) builds the concrete ones.

```python
@dataclass
class OrderService:
    mailer: Mailer          # Protocol
    orders: OrderStore      # Protocol

    def confirm(self, order: Order) -> None:
        self.orders.save(order)
        self.mailer.send(order.customer_email, "Order confirmed")
```

Clocks, random sources and `sleep` are dependencies too. Pass them in so tests can fix them.

A module-level singleton is acceptable only for a process-wide resource (an engine, a settings class). A hidden global that a constructor sets as a side effect is not: two instances overwrite each other.
