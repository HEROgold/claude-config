# claude-config

My user-level Claude Code rules and skills. `install.ps1` links them into `~/.claude`, so every project on the machine picks them up.

## Layout

| Path | Linked to | Loaded when |
| --- | --- | --- |
| `rules/*.md` | `~/.claude/rules/claude-config/` | Claude reads a file matching the rule's `paths:` frontmatter. A rule without `paths:` loads every session. |
| `skills/<name>/SKILL.md` | `~/.claude/skills/<name>` | Claude decides the task matches the skill's `description`, or you type `/<name>`. |

Version-specific rules live in `skills/<lang>/versions/<version>.md`, not in `rules/`. Files in `rules/` load for every matching path, but `paths:` can't check the project's language version. The main rule tells Claude which version files to read, so a project on an older version never loads them.

`rules/coding.md` holds the rules every language shares: tooling, order of work, version files and style. A language rule adds only that language's commands and idioms.

Rules hold what always applies when a matching file is touched. Anything needed only for some tasks, such as single-file scripts or design reviews, goes in a skill.

Each language gets a rule. Python also has a skill. The rule loads as soon as Claude touches a matching file. The skill covers questions asked before any file is open, and it points back to the rule, so the rule file is the only copy of the content.

## Install

```powershell
git clone https://github.com/HEROgold/claude-config $HOME\claude-config
& $HOME\claude-config\install.ps1
```

The script creates directory junctions, which need no admin rights. It is safe to re-run. If a real folder already sits at a target path, the script moves it to `~/.claude/backups/claude-config-<timestamp>/` and does not delete it.

`skills/gh` and `skills/unslop` are gitignored. They are installed from upstream, not written here. Notes of my own on top of an upstream skill go in a separate skill, such as `skills/gh-projects`, so an upstream update doesn't overwrite them.

`rules/unslop.md` has no `paths:`, so it loads every session. Its body is `@~/.claude/skills/unslop/SKILL.md`, which pulls the installed skill's text into context once per session. Updating the upstream skill updates the rule.
`settings.json` is not in this repo. To use the hooks on a new machine, add this to `~/.claude/settings.json`:

```json
"hooks": {
  "UserPromptSubmit": [
    { "hooks": [ { "type": "command", "command": "python \"$HOME/.claude/hooks/unslop_reminder.py\"", "timeout": 10 } ] }
  ],
  "PreToolUse": [
    { "matcher": "Bash|PowerShell", "hooks": [ { "type": "command", "command": "python \"$HOME/.claude/hooks/git_target_guard.py\"", "timeout": 15 } ] }
  ]
}
```

| Hook | What it does |
| --- | --- |
| `unslop_reminder.py` | Injects the unslop skill's rules into every turn. |
| `git_target_guard.py` | Before a git merge, cherry-pick, rebase, reset or commit, shows Claude the live branch and the commits the operation brings in or drops. Asks you to confirm when it moves more than one commit, or on `reset --hard`. |

## Adding a language

1. Write `rules/<lang>.md` with a `paths:` list of globs. Give it a Commands section (dependencies, lint and format, types, tests, where the version is recorded) and an Idioms section that maps the style rules in `coding.md` to the language.
2. Add the language's extensions to the `paths:` of `rules/coding.md`.
3. If questions about the language come up before any file is open, write `skills/<lang>/SKILL.md` with a `description` that names the language and its tools. Its body should tell Claude to read the rule file. Re-run `install.ps1` to link it.
