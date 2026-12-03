# Architecture

The architecture is good when a feature can be added, changed, removed and tested without touching unrelated code. A project's own layer diagram or architecture skill overrides this file.

## The dependency rule

Imports point inward, toward the domain. Infrastructure (HTTP clients, the database, Discord's gateway) depends on the domain's protocols. The domain never imports infrastructure.

```
app / entry points  ->  features  ->  domain  <-  infrastructure adapters
```

The domain defines the protocol, and the adapter implements it:

```python
# domain/reminders.py
class ReminderStore(Protocol):
    def due(self, now: datetime) -> Iterator[Reminder]: ...

# infrastructure/sql_reminders.py
class SqlReminderStore:
    def __init__(self, session: Session) -> None: ...
    def due(self, now: datetime) -> Iterator[Reminder]: ...
```

Write the allowed edges down (a diagram in a skill or README, one "depends on" line per package) and test them: a test that imports each package's modules and fails on a forbidden edge.

## Red flags

- An import cycle between packages or apps.
- A low layer importing a higher one, even lazily inside a function.
- A dependency the package uses but its `pyproject.toml` doesn't declare.
- Framework types (`Request`, an ORM `Session`, a Discord interaction) in domain functions.
- A `utils`, `common` or `helpers` package that every feature adds to.
- Shared mutable module state that features read and write.
- The database schema dictating the domain model, so rules live in whatever function happens to load the rows.

## Vertical slices

Group code by feature, not by technical layer. A feature folder holds its handlers, domain rules, storage and tests, so a change to that feature stays in that folder.

```
cogs/
  reminders/
    cog.py        # parses commands, replies
    domain.py     # rules, no I/O
    store.py      # database access
  tournament/
    ...
```

Inside a feature, the same dependency rule holds: `cog.py` imports `domain.py`, and `domain.py` imports neither `cog.py` nor the database driver.

## Ports and adapters

Each external system (Discord, Riot, Steam, the database) sits behind a protocol the application owns. Production passes the real adapter, tests pass a fake. A fake that can be loaded with data is worth more than mocks: every test reuses it.

## Cross-cutting concerns

Logging, tracing, error reporting, permissions and rate limits apply across features. Put them in one place the features pass through: a decorator, a middleware or pipeline step, or a base class used sparingly. A feature should not repeat the same try/log/report block.

## Decisions

Record a decision that is hard to reverse (a database, a transport library, an error-handling style) as a short ADR: context, decision, consequences. Point to it from the code it shapes, so the next reader doesn't relitigate it.
