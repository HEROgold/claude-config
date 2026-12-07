---
paths:
  - "**/*.{ts,tsx,js,jsx,mjs,cjs}"
  - "**/package.json"
  - "**/tsconfig*.json"
---

# TypeScript and JavaScript

The rules in `coding.md` apply. These are the TypeScript and JavaScript commands and idioms.

## Commands

- Use the package manager the lockfile shows: `pnpm-lock.yaml` means pnpm, `bun.lock` means bun, `package-lock.json` means npm. Add and remove with its `add` and `remove` commands, and run tools through it (`pnpm exec`, `bunx`, `npx`).
- Lint and format: the project's configured tool, such as `biome check --write`, or `eslint --fix` then `prettier --write`.
- Types: `tsc --noEmit`.
- Tests: the project's test script, such as `vitest run` or `bun test`.
- Version: `engines.node` in `package.json` and `target` in `tsconfig.json`.

## Idioms

- Don't write `export *` barrels. Export each name.
- A class that only stores its constructor arguments uses parameter properties (`constructor(private readonly client: Client)`), or is a plain object type.
- Write multi-line strings as template literals passed through a `dedent` tag when the project has one.
