# Architecture Decision Records

This folder records the significant design decisions for cql-test-content:
what was decided, why, and what was rejected.

## Conventions

- One decision per file, named `NNNN-kebab-case-title.md` and numbered in
  order.
- YAML frontmatter with `title`, `status`, `date` and `tags`.
- Status is `Proposed`, `Accepted`, `Deprecated` or `Superseded by ADR-NNNN`.
- Sections: Context, Decision, Alternatives Considered, Consequences, Agent
  Directives.
- Accepted ADRs aren't rewritten. To change a decision, write a new ADR that
  supersedes it, and update the old one's status.
- A decision that spans repos lives in the repo that owns the behaviour. The
  other repos link to it.

## Index

| ADR | Title | Status |
| --- | --- | --- |
| [0001](0001-shared-test-content-as-pinned-submodule.md) | Shared test content consumed as a pinned git submodule | Proposed |
