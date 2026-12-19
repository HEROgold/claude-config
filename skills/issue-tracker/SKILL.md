---
name: issue-tracker
description: Issue tracker lifecycle for GitHub, Azure DevOps and Linear. Use when turning a plan's build order into issues or work items, when starting, pausing, opening a PR for or finishing tracked work, or when a design change after approval changes planned items.
---

# Issue tracker

The tracker is where people and agents see what is planned, what is in progress and what is done. It stays useful only while it matches the work, so every change in the work is mirrored there. This skill holds the lifecycle. The tracker's own rules decide the item shapes, and a tracker-specific skill holds the commands.

## 1. Find the tracker

Check the repo's git remotes and its `CLAUDE.md`, `AGENTS.md` and `.claude/rules/`:

| Signal | Tracker |
| --- | --- |
| A remote on `github.com` | GitHub Issues, and Projects if the repo uses them |
| A remote on `dev.azure.com` or `*.visualstudio.com` | Azure DevOps Boards |
| The repo's docs name Linear, or branches and commits carry Linear ids like `ENG-123` | Linear |

When the docs name a tracker, the docs win over the remote. When nothing points at a tracker, stop here: the build order stays a checklist in the plan, and you don't ask about it.

Done when you can name one tracker, or have established there is none.

## 2. Find the tracker's rules

Each project decides its own hierarchy, item types, states, naming and required fields. Those rules decide how a build order becomes items, so read them before drafting anything.

1. Look in this project's memory for a `reference` memory named `issue-tracker-rules`. If it exists, check that the location it names still exists (the file, the wiki page, the section). If it does, read it and go to step 3.
2. Otherwise, ask the user where the tracker's rules live with `AskUserQuestion`. Offer the candidates you found, such as a `.claude/rules/*.md` file about the tracker, a CONTRIBUTING section or a wiki page, and let them name another.
3. Save the answer as a `reference` memory named `issue-tracker-rules` in this project's memory: the tracker, every place its rules live (rules are often split over a repo skill, a wiki page and other memories), and how to read each one (a path, a URL, or the command that fetches a wiki page). Next time step 1 finds it.

Done when you have read the rules and the memory points at them.

## 3. Load the tracker's commands

| Tracker | Load |
| --- | --- |
| GitHub | the `gh` and `gh-projects` skills |
| Azure DevOps | the repo's work-item skill if it has one (for example `azdo-work-items`), otherwise `az boards` with the `azure-devops` extension |
| Linear | the Linear MCP tools |

A repo's own skill or rule wins over this list.

## 4. Draft the items

Map the approved build order onto items the way the tracker's rules say: which step becomes which item type, under which parent, with which fields. Reuse the item the request named, such as an existing feature or PBI, instead of creating a duplicate. Search the tracker for matching open items before drafting new ones.

Read the parent before drafting under it. If its scope doesn't cover the work, for example a refactor item named as parent of a new feature, say so and ask which parent to use.

The text goes in the field the tracker's rules name. Without a rule, use the item's description or body field.

The plan file is local to this machine, so nobody else can open it. Write each scenario an item must pass into the item itself, with its name, trigger and outcome, not only its number. Copy the step's sequence diagram into the "For agents" section when the tracker renders Mermaid in item text, as GitHub does.

Write every item's text in two sections, people first, because people read the tracker's web view:

```markdown
## For people

<written with the writing-for-humans skill: what this step delivers and why, in plain sentences>

## For agents

<written with the mattpocock-skills:writing-for-agents skill: the module, its interface, the scenarios it must pass, the files to touch, and a completion criterion>
```

Load both writing skills before drafting. Link each item to the plan or design it came from when the tracker allows links.

Done when every build step maps to an item (new or existing) and every new item has both sections.

## 5. Get every item approved

Creating items is visible to everyone on the project, so each one is approved before anything is written.

- Ask with `AskUserQuestion`, up to 4 items per call, one question per item. Put the item's title, type, parent and full text in the option preview.
- Options per item: `Approve`, `Edit`, `Skip`. The user writes what to change in the notes or in "Other".
- Rewrite edited items and ask about them again.
- Write nothing to the tracker until every item is approved or skipped.

Then create the approved items in dependency order, parents first, and write each item's id next to its step in the plan's build order.

## 6. Keep the tracker in sync

| Event | Action | Approval |
| --- | --- | --- |
| Work on a step starts | Move its item to the tracker's in-progress state | none |
| A PR for a step opens | Move the item to review, and link the PR | none |
| The PR merges | Close the item, or move it to done | none |
| Work pauses (session ends, hand-off, blocked) | Post a status comment | none |
| A design change after approval changes the build order | Edit, add or close the affected items | per item, as in step 5 |

The tracker's rules name the states. Use their names, not the generic ones above.

A status comment uses the same two sections:

```markdown
## For people

<where the step stands, what is left, and anything blocking it>

## For agents

<the branch, the last commit, the next concrete action, open questions, and what "done" means for this step>
```

Done when the tracker shows the state the work is actually in.
