---
name: design-questions
description: Five design questions (coupling, cohesion, abstraction, encapsulation, separation of concerns) for code an agent wrote or is about to write. Use when reviewing agent-generated code, when one change breaks unrelated features, or when briefing an agent or planning a feature before code is generated.
---

# Design questions

An agent that writes code makes design decisions without saying so. These five questions make each decision visible, so you can review it or set it in the brief. The `solid` skill holds the fixes; this skill finds what to fix and what to say up front.

## The five questions

Ask each one about the code or the plan. Every answer names a file, class or function.

1. **Coupling: what else changes when this changes?** Pick one outside thing the code depends on (an API, a credential, the database, the env) and count the places that would change if it did. Credentials and client construction live in one place: one settings class and a client built from it. The language rule names the settings library (confkit for Python). Logic receives plain data or the client, and never reads environment variables or builds an HTTP client itself.
2. **Cohesion: does everything in this class or module serve one purpose?** Name the class's purpose in one short sentence. Each method that the sentence doesn't cover belongs in another class. Agents add a new feature as one more method on the nearest class, so check classes that grew in this change.
3. **Abstraction: what information does this code actually need?** List the fields the logic reads. Model those and drop the rest. A charge planner needs capacity and charge level, not voltage, chemistry and firmware. Fewer fields means more real-world things fit the model. Stop at the fields today's features read. A model generic enough for cases nobody has asked for gets harder to change safely.
4. **Encapsulation: who protects the rules?** Write down the invariants: rules that must hold after every operation, such as "stored energy stays between the reserve and the capacity". Each invariant has one owner, a class whose methods are the only way to change that state, and those methods check the rule. Use the language's access modifiers (`private`, no `pub`, a lowercase Go name). Where the language can't enforce privacy, as in Python and Lua, state the intent: leading-underscore fields and read-only properties. In every language, name methods after the operation (`discharge`, `set_reserve`).
5. **Separation of concerns: can each layer change on its own?** Domain logic imports no database, HTTP or UI code, and each of those layers can be swapped without editing the domain. A few well-split modules are enough.

The questions overlap on purpose. Low coupling and high cohesion come from the same split, and separation of concerns is the same idea at the package level.

## Reviewing code an agent wrote

1. Run all five questions against the diff, not only the one that looks relevant.
2. For each problem, report the question, the file and line, what the code does, and the smallest change that answers the question. Take the change from the `solid` reference the problem points to.
3. Before reporting a split, check it's worth its cost. A second class, module or layer earns its place when it removes a real coupling or protects a real invariant. For a short script, a finding can say "acceptable at this size" and stop.

The review is done when each of the five questions has either a finding or a stated reason the code already answers it.

## Briefing an agent before it writes code

Feature requirements alone leave the design to the agent. Add the answers to the brief:

- Boundaries: which module owns the new logic, which modules it may import, and which it must leave alone.
- The data the feature needs, by field name.
- The invariants and the class that owns each one.
- Where settings and outside clients come from.
- Why the split is there, in one sentence each, so the agent keeps to it when it hits a case the brief didn't cover.

Also ask the agent what would change if a requirement changed, for example a second energy provider or a new tariff type. The answer shows where it plans to couple things.

## Examples

[references/python-examples.md](references/python-examples.md) has a before and after for each question, from one small energy-optimizer app. Read it when a finding or brief needs a concrete pattern to point at. For another language, keep the split and write it with the idioms from that language's rule. The examples use `pydantic-settings` to stay short; in a project that follows `confkit.md`, use confkit.

Based on ArjanCodes, "5 Software Design Concepts Every (Vibe) Coder Needs to Know" (https://www.youtube.com/watch?v=RwSXwlyuIpI). The text and examples here are written for this skill.
