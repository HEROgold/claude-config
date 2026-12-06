---
paths:
  - "**/*.py"
  - "**/*.pyi"
  - "**/pyproject.toml"
  - "**/uv.lock"
  - "**/requirements*.txt"
---

# Python tooling

Use the existing CLI tools before editing files by hand. A tool that rewrites the file is faster and makes fewer mistakes than a manual edit.

## Running tools

- If the project lists the tool as a dependency, run it with `uv run <tool>`. That uses the version pinned in `uv.lock`.
- Otherwise use the global install (`ruff`) or run it without installing (`uvx pyrefly`).
- Run project code and tests with `uv run python ...` and `uv run pytest ...`. Don't call `python` or `pip` directly, and don't activate the venv by hand.
- Run a standalone script with `uv run <script>.py`, not `uv run python <script>.py`. Only the first form reads the script's inline dependencies (see below).

## Standalone scripts (PEP 723)

A script that lives on its own, outside a project's package, declares its Python version and dependencies in a `# /// script` block at the top of the file, as PEP 723 describes. Anyone can then run it with `uv run`, and uv installs what it needs into a cached environment.

- Start a new script with `uv init --script <script>.py --python <version>`. It writes the metadata block.
- Add a dependency with `uv add --script <script>.py <pkg>`, and remove one with `uv remove --script <script>.py <pkg>`. Don't edit the block by hand, and don't add the script's dependencies to the project's `pyproject.toml`.
- Run it with `uv run <script>.py`. When the block is present, uv ignores the surrounding project's dependencies, so the block must list everything the script imports.
- A script that only uses the standard library still gets the block, with `dependencies = []`, so `requires-python` is recorded.
- To pin versions for a script that others run, `uv lock --script <script>.py` writes `<script>.py.lock` next to it. Commit that file.
- For a script run directly on Linux or macOS, use the shebang `#!/usr/bin/env -S uv run --script`.

```python
# /// script
# requires-python = ">=3.12"
# dependencies = [
#     "httpx>=0.28",
# ]
# ///
import httpx
```

Code that the package imports, or that tests cover, belongs in the project with `uv add`, not in a script block.

## Dependencies (uv)

- Add a package with `uv add <pkg>`, or `uv add --dev <pkg>` for dev tools.
- In a uv workspace, pass `--package <member>` to target one member.
- Remove a package with `uv remove <pkg>`.
- Install the lockfile into the venv with `uv sync`. Regenerate the lockfile with `uv lock`, and upgrade one package with `uv lock --upgrade-package <pkg>`.
- Never hand-edit the dependency tables in `pyproject.toml`, and never edit `uv.lock`. Never use `pip install`.
- To start a new project, run `uv init`. Don't write `pyproject.toml` from scratch.

## Lint and format (ruff)

- After editing Python files, run `ruff check <glob> --fix --unsafe-fixes` on the files you touched, then `ruff format <glob>`.
- Fix by hand only the errors that ruff leaves behind.
- Read the project's ruff config in `pyproject.toml` or `ruff.toml` before adding a `# noqa`. Add one only when the rule really doesn't apply, and name the rule code.

## Types (pyrefly)

- Check types with `pyrefly check`.
- When annotations are missing, run `pyrefly infer <path>` first. It writes inferred annotations into the file. Review its output, then hand-write only what it couldn't infer.
- If the project uses a different checker (pyright, mypy, ty) in its config or CI, use that one to verify. `pyrefly infer` is still fine for filling in annotations.

## Code style

- Never write `from <mod> import *`. Import each name you use. In an `__init__.py` that re-exports names, import them explicitly and list them in `__all__`.
- Avoid `try`/`except`. Check the condition first when you can: `key in d` or `d.get(key)`, `isinstance`, `str.isdigit`, `Path.exists`.
- Use `try`/`except` only when no check can predict the failure, for example network calls, or file access another process may change. Catch the narrowest exception type, keep only the failing call inside `try`, and never write a bare `except:` or `except Exception: pass`.
- If an `__init__` only copies its parameters onto `self`, replace it with `@dataclass`. Declare each parameter as a field. Put keyword-only parameters after a `_: KW_ONLY` marker.

  ```python
  # Don't
  class Notifier:
      def __init__(self, client: Client, store: SteamSaleStore, *, color: int | None) -> None:
          self.client = client
          self.store = store
          self.color = color

  # Do
  @dataclass
  class Notifier:
      client: Client
      store: SteamSaleStore
      _: KW_ONLY
      color: int | None
  ```

  Keep a hand-written `__init__` if it validates, converts, or derives values. Keep it too if the class can't be a dataclass, for example when its base class defines its own `__init__`. If only part of the setup is extra work, keep the dataclass and do that work in `__post_init__`.
- Write a multi-line string as a triple-quoted string wrapped in `textwrap.dedent`, indented with the surrounding code. Don't build it from a parenthesised run of `"...\n"` literals. Start with `"""\` so the string doesn't begin with a newline.

  ```python
  # Don't
  code = (
      "import sys\n"
      "if len(sys.argv) > 1:\n"
      "    print(sys.argv[1])\n"
  )

  # Do
  code = dedent("""\
      import sys
      if len(sys.argv) > 1:
          print(sys.argv[1])
      """)
  ```

  Implicit concatenation is still fine for one long line split across source lines, where the parts hold no `\n`.

## Version-specific rules

Before writing Python, read `requires-python` in `pyproject.toml` (or `.python-version`) to find the lowest supported version. Then read every file in `~/.claude/skills/python/versions/` whose name is at or below that version. For example, a project on `>=3.15` reads `3.15.md`.

## Order of work

1. Make the change.
2. `ruff check <files> --fix --unsafe-fixes`, then `ruff format <files>`.
3. Run the type checker on the changed files.
4. Run the relevant tests with `uv run pytest`.
