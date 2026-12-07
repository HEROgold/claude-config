---
paths:
  - "**/*.rs"
  - "**/Cargo.toml"
---

# Rust

The rules in `coding.md` apply. These are the Rust commands and idioms.

## Commands

- Dependencies: `cargo add <crate>`, `cargo remove <crate>`. Start a project with `cargo new` or `cargo init`.
- Lint and format: `cargo clippy --fix --allow-dirty`, then `cargo fmt`.
- Types: `cargo check`.
- Tests: `cargo test`.
- Version: `rust-version` and `edition` in `Cargo.toml`.

## Idioms

- Don't write glob imports (`use foo::*`) outside a test module or a crate's own prelude.
- Don't call `unwrap()` or `expect()` outside tests. Return the error with `?`, or handle it.
- Write multi-line strings with `indoc!` when the crate depends on `indoc`. Otherwise use a `\` line continuation.
