---
name: python-scripts
description: Standalone Python scripts (one-off files outside a project's package) with PEP 723 inline dependencies, managed and run with uv. Use when writing, editing or running a single-file Python script, a helper or utility script, or any .py file that isn't part of a package, including when it needs a third-party library.
---

# Python scripts

A script that lives on its own, outside a project's package, declares its Python version and dependencies in a `# /// script` block at the top of the file, as PEP 723 describes. Anyone can then run it with `uv run`, and uv installs what it needs into a cached environment.

The general Python rules in `~/.claude/rules/python.md` (ruff, types, code style) still apply to scripts.

## Creating and editing

- Start a new script with `uv init --script <script>.py --python <version>`. It writes the metadata block.
- Add a dependency with `uv add --script <script>.py <pkg>`, and remove one with `uv remove --script <script>.py <pkg>`. Don't edit the block by hand, and don't add the script's dependencies to the project's `pyproject.toml`.
- A script that only uses the standard library still gets the block, with `dependencies = []`, so `requires-python` is recorded.

```python
# /// script
# requires-python = ">=3.12"
# dependencies = [
#     "httpx>=0.28",
# ]
# ///
import httpx
```

## Running

- Run it with `uv run <script>.py`. Don't use `uv run python <script>.py`: that form ignores the block, and imports of the script's dependencies fail.
- When the block is present, uv ignores the surrounding project's dependencies, so the block must list everything the script imports.
- For a script run directly on Linux or macOS, use the shebang `#!/usr/bin/env -S uv run --script`.

## Locking

To pin versions for a script that others run, `uv lock --script <script>.py` writes `<script>.py.lock` next to it. Commit that file.

## When it isn't a script

Code that the package imports, or that tests cover, belongs in the project with `uv add`, not in a script block.
