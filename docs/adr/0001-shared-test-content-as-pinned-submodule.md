---
title: "ADR-0001: Shared Test Content Consumed as a Pinned Git Submodule"
status: "Proposed"
date: "2026-12-03"
tags: ["test-content", "submodule", "fixtures", "vscode-cql", "cql-mcp"]
---

## 1. Context

Two projects drive the CQL Language Server and need a real CQL project to
test against:

- **vscode-cql**, the VS Code extension: manual UAT, the "Run Extension"
  launch, and future tests that run the language server.
- **cql-mcp**, the MCP server: integration tests and agent runbooks.

Each had its own small fixtures:

- **vscode-cql:** `simple-project`, with one real library and a handful of
  cases.
- **cql-mcp:** `test/fixtures/`.

Neither had documented expected results, and neither covered most features:

- validation;
- parameter tiers;
- debugging;
- runtime and compile errors;
- formatting;
- layout deviations.

The cql-mcp IG defaults only apply when `ig.ini` exists, and the extension's
layout detection needs a real IG layout. Neither fixture had both.

cql-test-content is one IG-layout CQL project with ten libraries, 35 test
cases and every expected result written down in `EXPECTED.md`. Each library
was checked through the cql-mcp tools and the LS before it was merged. The
question is how the consumers get it.

## 2. Decision

### 2.1 Consumers add this repo as a git submodule pinned to a commit

| Consumer | Path |
| --- | --- |
| vscode-cql | `test-content/` |
| cql-mcp | `test/content/` |

The submodule records an exact commit. A consumer moves the pin on purpose,
in its own PR, after checking that its tests still pass against the new
content. It never tracks a branch.

### 2.2 Unit tests never depend on it

- Each consumer keeps the small fixture its unit tests need inside its own
  repo. For vscode-cql that is `src/__test__/resources/test-workspace`.
- Tests that do use the content, such as integration tests, skip cleanly when
  the submodule isn't checked out.
- A plain clone without `--recurse-submodules` must still build and pass its
  unit tests.

### 2.3 Content and expected results change together

Every content change updates the matching `EXPECTED.md` section in the same
PR. It is checked by running the affected libraries through cql-mcp, and the
LS where cql-mcp has no tool, before merging. Each library has its own
`EXPECTED.md` section, so checks parse only that section.

### 2.4 Broken content is documented, not fixed

Some libraries are broken on purpose: `CompileErrorSample`,
`RuntimeErrorSample`, some `ValidationSample` cases, and the
`FormattingSample` expected output, which records today's formatter
behaviour.

- When the tooling's behaviour changes, update the expected result and say why
  in the PR.
- Don't change the content to hide a tooling bug.

### 2.5 The repo stays portable

- FHIR R4 4.0.1 with FHIRHelpers 4.1.0, and local terminology.
- No package downloads at compile time.
- No two paths that differ only by case, because macOS and Windows clones
  can't hold both.

## 3. Alternatives Considered

| Option | Why not |
| --- | --- |
| Copy the fixtures into each consumer | The copies drift, and expected results would need maintaining in two places. |
| Publish an npm package | Wrong channel for CQL and FHIR content. It adds a release step, and the content is invisible in the consumer's tree for manual UAT. |
| Download at test time (a git clone or archive in a script) | Breaks offline and restricted-network runs. The version used isn't recorded in the consumer's history. |
| One monorepo with the consumers | They are separate repos with separate release cycles. Merging them is out of scope. |
| Submodule tracking `main` instead of a pinned commit | A content change could break a consumer's tests without any change in that consumer. |

## 4. Consequences

### Positive

- One source of truth for CQL test content, with an expected result for
  every define and case.
- A consumer's history records exactly which content its tests ran against.
- The same project serves manual UAT in VS Code and automated MCP tests.

### Negative

- Contributors must run `git submodule update --init`, or clone with
  `--recurse-submodules`, to get the content.
- Moving the pin is a manual step in each consumer.
- `EXPECTED.md` must be kept in sync by hand, and the checks that compare it
  live outside this repo for now.

## 5. Agent Directives

- **MUST NOT** edit files under a consumer's submodule path (`test-content/`,
  `test/content/`) from the consumer repo. Change them in cql-test-content,
  then move the pin.
- **MUST** update the matching `EXPECTED.md` section in the same change as
  any `.cql`, FHIR resource, valueset or `config.jsonc` change, and rerun the
  affected libraries before proposing it.
- **MUST** move a consumer's pin only in its own PR, after its tests pass
  against the new commit.
- **MUST NOT** make a consumer's unit tests depend on the submodule.
- **MUST NOT** add a file or folder whose path differs from an existing one
  only by case.
- **MUST NOT** change deliberately broken content to work around a tooling
  bug. Document the behaviour in `EXPECTED.md` instead.
