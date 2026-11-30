# cql-test-content

Shared CQL/FHIR test content for the VS Code CQL extension and the cql-mcp
server: a FHIR Implementation Guide in the HL7 IG Publisher layout, with
libraries, test cases, terminology, and documented expected results covering
every extension and MCP feature.

## Status

This repo is being bootstrapped. Only `LICENSE`, this README and `.gitignore`
exist so far. The IG files, libraries, test cases and `EXPECTED.md` land in
follow-up PRs. The layout below is the intended structure, not what is
currently checked in.

## Purpose

One real CQL project that both consumers can use as a fixture:

- [vscode-cql](https://github.com/cqframework/vscode-cql), for manual UAT and
  LS-backed tests.
- [cql-mcp](https://github.com/cqframework/cql-mcp), for integration tests and
  agent runbooks.

Every expected result is documented, so a run can be checked against a known
answer.

## Layout

The repo root is the IG. There is a single project and no multi-project
workspace.

```text
cql-test-content/
  ig.ini                    names the IG resource and FHIR version
  README.md
  LICENSE
  .gitignore
  EXPECTED.md               expected result of every define, every test case
  input/
    cql-test-content.json   ImplementationGuide resource
    cql/                    libraries (*.cql) and cql-options.json
    resources/
      library/              Library resources
      measure/              Measure-<Name>.json
    vocabulary/
      valueset/             local value sets (JSON)
    tests/
      config.jsonc
      measure/<Measure>/<case-id>/
      library/<Library>/<case-id>/
```

- `ig.ini` names the IG resource (`input/cql-test-content.json`), the
  template (`fhir2.base.template#0.1.0`) and FHIR version 4.0.1. The CQL
  language server reads `ig.ini` and the IG resource to find the IG root,
  the package id, the canonical base and any package dependencies.
- The IG resource sets `path-binary` to `input/cql`, as the IG Publisher
  layout requires. The tools read the files directly; nothing here needs
  the IG Publisher to run.
- `input/tests` is the CQF test-case convention. The VS Code extension and
  cql-mcp read it; the publisher does not.
- Libraries are split one per concern, so a failure stays isolated to the
  feature it exercises.

## Using it with VS Code

Open the repo root as the workspace folder. If the repo is a submodule of
another project, open the submodule folder.

## Using it with cql-mcp

`ig.ini` makes cql-mcp apply IG defaults (`rootDir`, `input/vocabulary/valueset`
and `input/cql/cql-options.json`). Point the server at the repo root:

```sh
CQL_MCP_WORKSPACE=/path/to/cql-test-content \
CQL_LS_VERSION=5.1.0 \
npx -y --package=<tarball-url> cql-mcp
```

`5.1.0` is the language server version vscode-cql pins; cql-mcp defaults to
`5.0.0`. Set `CQL_LS_JAR_PATH` instead to use a local `cql-ls-server-*.jar`.

The servers write run records to `.cql-debug/` in the workspace. It is
gitignored.

## Adding it as a submodule

```sh
git submodule add https://github.com/cqframework/cql-test-content.git <path>
git submodule update --init
```

In CI, check out submodules with `actions/checkout`:

```yaml
- uses: actions/checkout@v4
  with:
    submodules: true
```

## Conventions

- FHIR R4 (4.0.1) with FHIRHelpers 4.1.0. No QICore, so compiling needs no
  package downloads.
- Terminology is local, in `input/vocabulary/valueset`.
- Test case folders are lowercase, the convention real CQF IGs use:
  `input/tests/measure/<Measure>/<case-id>/` and
  `input/tests/library/<Library>/<case-id>/`.
- `EXPECTED.md` records every define's expected result and stays in sync
  with the content.

## Contributing

Open a PR. Keep `EXPECTED.md` in sync with any content change.

## License

Apache License 2.0. See [LICENSE](LICENSE).
