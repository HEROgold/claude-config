---
name: scripts
description: Standalone single-file scripts in C#, TypeScript/JavaScript, Rust or Go, with their runtime and dependencies declared in the file and run with one command. Use when writing, editing or running a one-off helper or utility script outside a project's package. For Python scripts, use the python-scripts skill.
---

# Single-file scripts

A script that lives on its own, outside a project, declares what it needs in the file itself. Anyone can then run it with one command, and nothing gets added to a project's manifest. Python does this with PEP 723 (see the `python-scripts` skill). Other languages:

| Language | Declare dependencies | Run |
| --- | --- | --- |
| C# (.NET 10+) | `#:package Name@1.2.3` lines at the top. `#:sdk` and `#:property` set the SDK and build properties. | `dotnet run script.cs` |
| TypeScript/JavaScript (Deno) | Import specifiers carry the source and version: `import x from "npm:pkg@1.2"`, `jsr:@scope/pkg@1`. | `deno run --allow-<what it needs> script.ts` |
| TypeScript/JavaScript (Bun) | Plain imports. Bun installs missing packages on first run when no `node_modules` is present. Pin versions in the import (`"pkg@1.2"`). | `bun script.ts` |
| Rust | A `---cargo` frontmatter block with a `[dependencies]` table. | `cargo -Zscript script.rs` on nightly, or `cargo script.rs` where the toolchain has it stable. Check `cargo --version` first. |
| Go | No inline form. Put the script in its own folder with a `go.mod`, or under the project's `cmd/<name>/`. | `go run .` in that folder |

## Rules

- A script with no dependencies still records its runtime version where the format allows it, such as `#:property TargetFramework=net10.0`.
- For a script run directly on Linux or macOS, use a shebang: `#!/usr/bin/env -S dotnet run`, `#!/usr/bin/env -S deno run`, `#!/usr/bin/env bun`.
- The language rule (`csharp.md`, `typescript.md`, ...) still applies: format and lint the script like project code.
- Code that the project imports, or that tests cover, belongs in the project with the package manager, not in a script.
