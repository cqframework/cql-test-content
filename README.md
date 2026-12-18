# cql-test-content

Shared CQL/FHIR test content for the VS Code CQL extension and the cql-mcp
server: a FHIR Implementation Guide in the HL7 IG Publisher layout, with
libraries, test cases, terminology, PlanDefinition samples, and documented
expected results covering every extension and MCP feature.

## Libraries

Ten libraries in `input/cql`, one per concern, with 36 test cases. Every
expected result is in [EXPECTED.md](EXPECTED.md), in a section named after
the library.

| Library | Exercises | Tests | Cases |
| --- | --- | --- | --- |
| `CMS10FHIRSampleScreening` | Flagship measure: populations, valuesets, queries, interval and quantity math, library and test-case parameter tiers, a suite-level `Group` and `.madie` | `input/tests/measure/` | 6 |
| `SampleCommon` | Shared functions, overloads and a fluent function; no tests of its own | none | 0 |
| `CMS2FHIRSampleDebug` | Debugger: multi-line defines, nested function calls, a step into SampleCommon, a deep `with ... such that` query; `EXPECTED.md` has a debug walkthrough | `input/tests/measure/` | 3 |
| `ParametersSample` | Every practical parameter type, with global, library, version-pinned and test-case tiers in `config.jsonc`, and a default nothing overrides | `input/tests/library/` | 4 |
| `ValidationSample` | One case per test-case validation check, including `sharedDirs` and bundles | `input/tests/library/` | 13 |
| `RuntimeErrorSample` | Defines that throw or return null at runtime, and how one error affects a case | `input/tests/library/` | 6 |
| `CompileErrorSample` | Deliberate compile errors and warnings (diagnostics) and a failed suite run | `input/tests/library/` | 1 |
| `FormattingSample` | Format Document: the exact formatter output is the expected result | `input/tests/library/` | 1 |
| `FlatLayoutSample` | Flat test layout, `input/tests/<Lib>/` (layout warning) | `input/tests/` | 1 |
| `StandardLayoutSample` | Standard capitalized test layout (no layout warning) | `input/tests/PlanDefinition/` | 1 |

`FHIRHelpers` 4.1.0 is also in `input/cql`.

Some content is broken on purpose: `CompileErrorSample` does not compile,
`RuntimeErrorSample` and some `ValidationSample` cases fail when run, and
`FormattingSample` is badly formatted. Their `EXPECTED.md` sections say what
each failure should look like.

## Resources

Five PlanDefinitions and three ActivityDefinitions in `input/resources`, for
the vscode-cql FHIR resource viewer
([#205](https://github.com/cqframework/vscode-cql/issues/205),
[#210](https://github.com/cqframework/vscode-cql/issues/210)). They have no
tests of their own; open `PlanDefinition-UAT-Routing-Parent.json` or
`PlanDefinition-PriorAuth-Sample.json` with the CQL FHIR Resource Editor. The
expected viewer results are in [EXPECTED.md](EXPECTED.md), in the section
"PlanDefinition routing samples".

| Resource | Exercises |
| --- | --- |
| `PlanDefinition/UAT-Routing-Parent` | `definitionCanonical` routing from actions to a sub-plan, an activity, outcome pills and a missing target; a decision node that also routes to a sub-plan |
| `PlanDefinition/UAT-Routing-StepTherapy` | Sub-plan target, with Approved and Denied outcome actions |
| `ActivityDefinition/UAT-Request-Documentation` | Activity target |
| `ActivityDefinition/PAA-Approved`, `ActivityDefinition/PAA-Denied` | Outcome targets |
| `PlanDefinition/PriorAuth-Sample` | A six-level decision chain with Has, No and Unknown edges, embedded `cqf-logicDefinition` define text for the CQL drawer, and outcome PlanDefinition targets |
| `PlanDefinition/PriorAuth-Criteria-Met`, `PlanDefinition/PriorAuth-Criteria-Not-Met` | Outcome PlanDefinitions (one action, no condition, no definition): one with a title, one without |

The parent also points at `PlanDefinition/UAT-Does-Not-Exist`, which is
missing on purpose. They also exercise the viewer's IG index refresh when
resource files are created, deleted or moved. The CQL tools ignore them.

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
  EXPECTED.md               expected results for every library and test case
  input/
    cql-test-content.json   ImplementationGuide resource
    cql/                    libraries (*.cql) and cql-options.json
    resources/
      plandefinition/       PlanDefinition samples for the resource viewer
      activitydefinition/   ActivityDefinition samples for the resource viewer
    vocabulary/
      valueset/             local value sets (JSON)
    tests/
      config.jsonc          parameters, validation and run settings
      measure/<Measure>/<case-id>/
      library/<Library>/<case-id>/
      shared-resources/     shared resources, read through sharedDirs
      FlatLayoutSample/<case-id>/          layout deviation (flat)
      PlanDefinition/StandardLayoutSample/<case-id>/
```

There are no Library or Measure resources; the tools read the `.cql` files
directly. `input/resources` holds only the PlanDefinition and
ActivityDefinition samples.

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
  `input/tests/library/<Library>/<case-id>/`. The two layout libraries are
  the deliberate exceptions.
- The case folder name is the Patient id. Every case has a MeasureReport
  carrying its title (`cqm-testCaseDescription`), because that is where the
  VS Code explorer reads it; library cases use one with no `group`.
- Never add a folder that differs from an existing one only by case (for
  example `Library/` next to `library/`). macOS and Windows clones cannot
  hold both.
- `EXPECTED.md` records every define's expected result and stays in sync
  with the content.

## Contributing

Open a PR. Keep `EXPECTED.md` in sync with any content change.

## Design decisions

Design decisions are recorded as ADRs in [docs/adr](docs/adr/README.md).
[ADR-0001](docs/adr/0001-shared-test-content-as-pinned-submodule.md) covers
how consumers use this repo: as a pinned git submodule, with unit tests that
never depend on it.

## License

Apache License 2.0. See [LICENSE](LICENSE).
