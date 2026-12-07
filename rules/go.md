---
paths:
  - "**/*.go"
  - "**/go.mod"
---

# Go

The rules in `coding.md` apply. These are the Go commands and idioms.

## Commands

- Dependencies: `go get <module>@<version>`, then `go mod tidy`. Start a module with `go mod init`.
- Lint and format: `golangci-lint run --fix` if the project configures it, then `gofmt -w` (or `goimports -w`).
- Types: `go vet ./...`.
- Tests: `go test ./...`.
- Version: the `go` directive in `go.mod`.

## Idioms

- Never discard an error with `_`. Return it wrapped with `fmt.Errorf("...: %w", err)`, or handle it.
- Don't dot-import packages (`import . "pkg"`).
- Write multi-line strings as raw string literals in backticks.
