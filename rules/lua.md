---
paths:
  - "**/*.lua"
  - "**/.emmyrc.json"
  - "**/.luarc.json"
---

# Lua

The rules in `coding.md` apply. These are the Lua commands and idioms.

## Commands

- Format: `stylua <files>` if the project has a `stylua.toml`.
- Types: `emmylua_check .`, with `.emmyrc.json` pointing `workspace.library` at the API type library the code runs against.
- Lua has no standard package manager. Dependencies are whatever the host (a game, an editor) provides, so don't vendor libraries without asking.

## Idioms

- Declare every variable `local`. A missing `local` creates a global.
- Annotate functions and tables with EmmyLua `---@param`, `---@return` and `---@class` comments, so the checker can see the types.
- Call through a closure in `pcall`: `pcall(function() return obj.method(args) end)`. Passing the function and its arguments to `pcall` hides the call from the checker.
- For Factorio mods, also load the mod in a headless `--create` run before handing it over. API methods are dot calls with no `self`.
