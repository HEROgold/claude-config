---
name: better-todo-tree
description: TODO, HACK, BUG and NOTE comments in the Better Todo Tree VS Code extension (FanaticPythoner.better-todo-tree). Use when configuring the extension, when a marker doesn't show up in the tree or its link doesn't open, or when sweeping a repo for unlinked or stale markers.
---

# Better Todo Tree

`~/.claude/rules/claude-config/comment-markers.md` defines the markers and their link format. Read it first if it isn't in context.

## Settings

These go in the VS Code user settings. They match the markers and pull the link out as a sub tag, so `TODO(#12): text` shows as `12` with the text under it.

```json
"better-todo-tree.general.tags": ["BUG", "HACK", "FIXME", "TODO", "XXX", "NOTE", "[ ]", "[x]"],
"better-todo-tree.regex.subTagRegex": "^\\s*\\(#?([^)]*)\\):?\\s*"
```

The click URL differs per repo, so it goes in that repo's `.vscode/settings.json`. Ask before you commit it to a shared repo.

```json
"better-todo-tree.tree.subTagClickUrl": "https://github.com/<owner>/<repo>/issues/${subTag}"
```

For Azure DevOps the URL is `https://dev.azure.com/<org>/<project>/_workitems/edit/${subTag}`. One URL serves every sub tag, so only same-repo issue links open the right page. Links to another repo and `NOTE` paths don't.

## When a marker is missing from the tree

Check these in order:

1. **Case.** Matching is case-sensitive by default, so `todo` and `Todo` don't match. Fix the comment. Setting `regex.regexCaseSensitive` to `false` also matches ordinary comments that start with "note" or "bug".
2. **Tag list.** Setting `general.tags` replaces the default list, so it must name every tag.
3. **Position.** The marker must come first in the comment.
4. **Scope.** Look at `tree.scanMode`, `filtering.includeGlobs` and `filtering.excludeGlobs`.

The extension also reads the older `todo-tree.*` names, so look for both prefixes.

## Sweep a repo

1. List the markers in tracked files, leaving out vendored code:

   ```text
   git grep -nE "\b(TODO|HACK|BUG|NOTE|FIXME|XXX)\b"
   ```

2. Sort each one: linked, unlinked, or only a word in ordinary text.
3. Look up the state of every linked issue, for example with `gh issue view <n> --json state,title`. A marker whose issue is closed is stale. Check that each `NOTE` link points to a file and heading that exist.
4. Report unlinked markers, stale markers and broken links, each with its file and line. Change nothing yet.
5. Ask which ones to fix. For unlinked markers, follow "Linking an issue" in the rule.

The sweep is done when every match from step 1 is sorted.
