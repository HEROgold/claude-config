---
paths:
  - "**/*.{py,pyi,ts,tsx,js,jsx,mjs,cjs,rs,go,cs,lua}"
---

# Comment markers

Four uppercase markers flag comments that need attention later. Each carries a link in brackets, in the language's comment syntax.

| Marker | Use for | Links to |
| --- | --- | --- |
| `TODO(#12): text` | Work to do later | An issue |
| `BUG(#12): text` | A bug you found and aren't fixing now | An issue |
| `HACK(#12): text` | A temporary workaround | A high-priority issue that covers removing it |
| `NOTE(docs/matches.md#ending): text` | A caution that needs more explanation than fits here | Documentation, ideally with an example case |

- Finish the work instead of leaving a `TODO`, `BUG` or `HACK` where you can. These markers exist to be removed.
- For an issue in another repo, write `TODO(<repo>#12)`.
- If a `NOTE` has no documentation to link to, write a short section with an example case and link that.
- Every other comment states only a fact the code can't show, without issue links, dates or history.

## Linking an issue

1. Search the project's issue tracker for an existing issue, and link it if there is one.
2. Otherwise ask the user whether to create one, with the ask tool. Name the marker, the file and the proposed title.
3. If they approve, create the issue and link it.
4. If they decline, or you can't ask, write the marker without brackets: `TODO: text`.

List every marker you placed in your summary, and say which ones have no issue.

## Before merging

- A `HACK` merges only with a high-priority issue linked. Resolve any other `HACK` in the PR. Find out what high priority means in this project from its labels, board fields or contributing docs.
- Every `TODO` and `BUG` should have its issue linked. The reviewer decides about any that don't.
