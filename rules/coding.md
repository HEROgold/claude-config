---
paths:
  - "**/*.{py,pyi,ts,tsx,js,jsx,mjs,cjs,rs,go,cs,csproj,lua}"
  - "**/{pyproject.toml,package.json,Cargo.toml,go.mod}"
---

# Coding in any language

These rules hold in every language. Each language's rule file (`python.md`, `csharp.md`, ...) names the commands that carry them out.

## Tooling

- Use the existing CLI tools before editing files by hand. A tool that rewrites the file is faster and makes fewer mistakes than a manual edit.
- Add and remove dependencies with the package manager's own commands. Never hand-edit the dependency tables in a manifest, and never edit a lockfile.
- Start a new project with the toolchain's init command. Don't write the manifest from scratch.
- Run a tool at the version the project pins, if it pins one. Otherwise use the global install.
- Fix by hand only the problems the autofixer leaves behind.
- Read the project's lint config before you suppress a warning. Suppress it only when the rule really doesn't apply, and name the rule code.

## Order of work

1. Make the change.
2. Run the linter with autofix, then the formatter, on the files you touched.
3. Run the type checker or compiler.
4. Run the relevant tests.

## Version-specific rules

Before writing code, find the lowest language version the project supports. The language's rule file says where it is recorded. Then read every file in `~/.claude/skills/<lang>/versions/` whose name is at or below that version.

## Style

- Every name in a file has a visible source. Import names one by one, and don't use wildcard imports or wildcard re-exports.
- Don't use exceptions for control flow. Check the condition first when a check can predict the failure. Where errors are values, handle every one: don't discard or force-unwrap them outside tests.
- When an exception can't be predicted, catch the narrowest type, keep only the failing call inside the `try`, and never swallow it silently.
- Don't write a constructor that only copies its parameters onto fields. Use the language's record or data-class form.
- Write a multi-line string as one literal block indented with the surrounding code, not as a run of concatenated `"...\n"` pieces.
