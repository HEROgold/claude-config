---
name: design-diagrams
description: Design a feature as Mermaid class, sequence and flowchart diagrams in a plan, so the user can review and fix the design before code exists. Use whenever plan mode is active, and when asked to add or build a new feature.
---

# Design diagrams

Design problems are cheap to fix in a diagram and expensive to fix in code. This skill turns a feature request into a plan made of diagrams. The user reviews it in plan mode, highlights the parts that are wrong and comments on them, and only an approved design becomes code.

The diagrams look at one design from three angles:

- The **class diagram** shows the modules and their interfaces: what exists.
- The **sequence diagrams** show how modules call each other in each scenario: what happens. Scenarios are the most important part. They show whether the design works.
- The **flowcharts** show the branching logic inside a module: how it decides.

## 1. Get into plan mode

Plan mode lets the user highlight any line of the plan and comment on it. If the session is already in plan mode, go on to step 2.

Otherwise, ask the user with `AskUserQuestion` whether you may switch to plan mode to design the feature. On approval, call `EnterPlanMode`. If they decline, write the plan to `~/.claude/plans/<feature-slug>.md`, show it in your reply, and continue.

## 2. Load the design vocabulary and read the code

Load these skills when they are installed:

- `mattpocock-skills:codebase-design` for the terms module, interface, seam, adapter and depth. The diagrams use these terms.
- `design-questions` for the review in step 4.
- `frontend-design` (installed from the plugin as `frontend-design:frontend-design`) for the HTML page in step 5.

Then read what the design has to fit into: the project's glossary (`GLOSSARY.md`, `CONTEXT.md`), its design records (`docs/adr/`, `DESIGN.md`, `ARCHITECTURE.md`) if it has them, and the code the feature touches. Use the project's names for existing modules.

If the code shows that the request is already partly built, or could mean two different things, ask the user with `AskUserQuestion` before drawing anything. A design for the wrong reading wastes the whole review.

Done when you can name every existing module the feature touches and every new one it needs, and the request has one reading.

## 3. Write the plan

Write the whole plan in one pass, with these sections in this order. Use Mermaid code blocks for every diagram, because the user comments on the plan's text, and a Mermaid line like `Lobby->>Match: start(players)` is something they can highlight.

```markdown
# <Feature name>

## Summary
What the feature does for its user, in 2 to 4 sentences, and what is out of scope.

## Modules
<class diagram>

## Scenarios
<numbered list of scenarios>

## Interactions
<one sequence diagram per scenario>

## Logic
<one flowchart per module with branching logic>

## Open questions

## Build order
```

### Modules: the class diagram

- One class per module the feature adds or changes, plus the existing modules they call directly. Show existing modules the feature doesn't change with only the members it uses.
- A module that isn't a class, such as a file of functions or a script entry point, is still a class box, marked `<<function>>` or `<<module>>`. Code in another language, such as a browser script next to a server, goes in its own `namespace` block in that language's style.
- Members are the module's interface: what a caller calls or reads, including the events it raises. Leave out private fields and helpers. A module's interface also includes invariants, ordering rules and error modes. Put those in a `note for <Module>`, and break its lines with `<br>`. Mermaid shows `\n` in a note as literal text.
- Mark the seams. An interface or abstract type at a seam gets `<<interface>>`, and each class that fills it gets `<<adapter>>`. Existing interfaces keep their mark. For a seam the feature adds, one adapter means a hypothetical seam: add it only when something already varies across it, such as a test fake and a real implementation.
- Mark what changes. Define `classDef new` and `classDef changed` with a fill colour, and apply them with `cssClass "A,B" new` or `class A:::new`. Unchanged modules keep the default style. Say in one line under the diagram what each style means.
- Write signatures in the project's language style, so the diagram reads like the code it becomes. Generics are the exception: Mermaid needs `List~T~`, not `List<T>` or `list[T]`.

### Scenarios

List every scenario before drawing any, so a missing scenario shows up as a missing line the user can comment on:

1. The happy path of each user-visible action.
2. Each failure that changes the flow: invalid input, a timeout, a disconnect, a conflict with a concurrent action, a missing or stale record, a dependency that is down.
3. Each edge case the request or the code makes likely: the first use, an empty list, the maximum size, a repeated request.

Give each scenario a short name and one line saying what triggers it and what the outcome must be. Failures that take the same path through the modules and differ only in the cause share one scenario, with the causes listed. Failures that take a different path get their own.

### Interactions: one sequence diagram per scenario

- Title each diagram with the scenario's number and name.
- Participants are modules from the class diagram, plus actors outside the codebase (the user, a browser, the database, an external API).
- A call is `A->>B: member(args)`, and the member is on B's interface in the class diagram, written the same way.
- An event or callback is `A-)B: EventName(args)`, and the event is on A's interface, the module that raises it. A delegate or callback passed in is drawn from the module that supplied it.
- Show the return or the error with `-->>`. Use `alt`, `opt`, `loop` and `par` blocks where the flow branches, repeats or runs concurrently.
- Draw every hop. A call that passes through a module goes through that module in every diagram, so the scenarios stay comparable.
- Internal steps that aren't calls, such as a counter going up or a connection closing, are a `Note over` the module, not an arrow.
- End every failure scenario in a visible outcome: an error the caller receives, a state that is rolled back, a retry.

### Logic: flowcharts

Draw one `flowchart TD` per module whose behaviour branches on state or input: validation, state machines, retries, scheduling. Label every decision with the condition and every edge out of it with the answer. Each end node states the outcome. Skip modules that only pass calls through, and say which ones you skipped.

### Check consistency

The three diagram types describe one design, so they have to agree:

- Every sequence participant and every flowchart module is a class in the class diagram.
- Every call in a sequence diagram exists on the receiving class's interface, and every event on the raising class's interface, with the same name and arguments.
- Every method and event on a new or changed interface is used by at least one scenario. An unused one is either missing a scenario or not needed. Constructors and plain data fields don't count.
- Every scenario in the list has a sequence diagram.

Done when all four checks pass.

## 4. Review the design

Run the five `design-questions` (coupling, cohesion, abstraction, encapsulation, separation of concerns) against the diagrams, then the `codebase-design` checks: the deletion test on each new module, and one adapter means a hypothetical seam. Fix what the diagrams can fix. Put the rest under "Open questions", each with the question, the module it concerns and your recommended answer.

Then fill in "Build order": one step per module or interface, ordered so each step builds on finished ones. Each step names the module, its interface from the class diagram, and the scenarios it makes pass.

Done when every finding is either fixed or listed as an open question, and every scenario is covered by a step.

## 5. Render the HTML page

The plan is for commenting. The HTML page is for looking: rendered diagrams, side by side. Write it next to the plan file in `~/.claude/plans/`, with the plan's file name and `.html` in place of `.md`.

Copy [assets/page.html](assets/page.html) and fill in the parts in capitals. The template's script gives every diagram what the user needs to read it, so keep the script and the class names it relies on:

- Every diagram can zoom and pan (buttons, Ctrl + scroll, drag) and open in the full window.
- The sidebar lists the sections, then an index of every diagram grouped by section. The script builds the index from the figures.
- Any link to a diagram scrolls to it and highlights it. Each scenario and each build step links to its diagram with `<a class="jump" href="#s1">diagram</a>`.
- A red banner at the top lists any diagram that fails to parse.

Put each diagram in its own `<figure id="...">` with an `<h3>` title: `class-diagram` for the class diagram, `s1`, `s2` and so on for the sequence diagrams, and `f-<module>` for the flowcharts. Sequence diagrams and flowcharts go in a `.grid`, several per row. Put a `.legend` list directly under every diagram that uses styles, with one item per style. Copy each Mermaid block unchanged and HTML-escaped (`<` as `&lt;`, `>` as `&gt;`, `&` as `&amp;`). Write the text sections (summary, scenarios, open questions, build order) as HTML paragraphs and lists with `<code>` for names, not as the plan's raw markdown.

Apply `frontend-design` to the styling through the CSS. To match the diagrams to the page, change `themeVariables` in the script and nothing else there. Then open the page in the default browser (`Start-Process <path>` on Windows, `open` on macOS, `xdg-open` on Linux).

If the banner shows errors, the same Mermaid is broken in the plan. Fix it in both places.

## 6. Present, revise, repeat

Call `ExitPlanMode` to present the plan. When the user comments on a part:

1. Change that part.
2. Change every other diagram that shows the same module, member or call, so a renamed method is renamed in every sequence diagram too.
3. Run the consistency checks from step 3 again.
4. Write the HTML page again and present the plan again.

When the user asks for alternatives to a module's interface, follow `DESIGN-IT-TWICE.md` from `codebase-design`. Don't run it unless asked, because it spawns several sub-agents.

## 7. After approval

The build order is the implementation brief: build one step at a time, against the interface and scenarios the step names. Then load the `issue-tracker` skill to turn the build order into tracked items and to keep them up to date while the work goes on.
