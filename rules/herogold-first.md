---
paths:
  - "**/*.{py,pyi,ts,tsx,js,jsx,mjs,cjs,rs,go,cs,csproj,lua}"
  - "**/{pyproject.toml,package.json,Cargo.toml,go.mod}"
---

# Use HEROgold's own libraries first

When one of HEROgold's libraries covers what the code needs, use it instead of a third-party package or a hand-rolled version. A language rule names the library for each job, such as `confkit.md` for Python settings and `herogold-orm.md` for Python models.

## When the library falls short

These are the herogold-first steps:

1. Ask the user, then open an issue on the library's repo that describes what is missing. `comment-markers.md` has the steps.
2. Patch around it locally, in the smallest place you can.
3. Mark the patch with a TODO that links the issue, in the language's comment syntax: `# TODO(herogold#<n>)` for HeroPy, `TODO(<repo>#<n>)` for other repos.
4. Tell the user you did this. Don't quietly fall back to another library or pattern.

Remove the patch once the library release with the fix is in the project.
