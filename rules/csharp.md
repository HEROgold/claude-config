---
paths:
  - "**/*.cs"
  - "**/*.csproj"
  - "**/*.sln"
  - "**/*.slnx"
  - "**/Directory.*.props"
---

# C#

The rules in `coding.md` apply. These are the C# commands and idioms.

## Commands

- Dependencies: `dotnet add package <pkg>`, `dotnet remove package <pkg>`. Start a project with `dotnet new`.
- Lint and format: `dotnet format` on the project or solution.
- Types: `dotnet build`. Treat new warnings as errors to fix.
- Tests: `dotnet test`.
- Version: `TargetFramework` and `LangVersion` in the `.csproj` or `Directory.Build.props`.

## Idioms

- Check first with the `Try` pattern (`int.TryParse`, `dict.TryGetValue`) instead of catching the exception.
- A class that only stores its constructor arguments is a `record`, or uses a primary constructor.
- Write multi-line strings as raw string literals (`"""`). The compiler strips the indentation of the closing quotes.
- Keep state private and expose operations. Use `private`, `readonly` and `init` rather than a naming convention.
