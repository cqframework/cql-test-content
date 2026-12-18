# Expected results

Expected value of every define, for every test case, in this repo. Run a
library with the VS Code CQL extension or the cql-mcp tools and compare the
results with the tables here. The last two sections give the expected viewer
results for the PlanDefinition and Questionnaire samples in `input/resources`.

How to read this file:

- Each library has a `##` section. Each test case has a `###` heading with
  its folder name, which is the patient id.
- Tables list every define in source order, with the value as the engine
  prints it. `null` is a null result. Tuples are shown on one line.
- Resources print as `Type(id=...)`. The order of resources a retrieve
  returns is not defined. Compare these lists as sets. Lists built with
  `sort by` (`Screening Readings`) are ordered.
- Timestamps are printed in UTC (`+00:00`) because the test data uses `Z`.
- Parameter source says where the Measurement Period came from:
  `config-library` and `config-test-case` are tiers of
  `input/tests/config.jsonc`; `default` is the CQL default.
- Each case also lists the counts its MeasureReport expects (IP, DEN,
  DENEX, NUMER). They equal the `Initial Population`, `Denominator`,
  `Denominator Exclusions` and `Numerator` rows (true is 1, false is 0).
- The CQL default of `Measurement Period` has no UTC offset, so it follows
  the time zone of the machine that runs it. The config entries pin `Z`.

## CMS10FHIRSampleScreening

Library `CMS10FHIRSampleScreening` version `1.0.0`. Six test cases under
`input/tests/measure/CMS10FHIRSampleScreening/`, with a suite-level
`Group-CMS10FHIRSampleScreening.json` and `.madie`.

Parameter tiers:

| Case | Measurement Period | Source |
| --- | --- | --- |
| 1 | 2026-01-01 to 2027-01-01 | `config-library` |
| 2 | 2026-01-01 to 2027-01-01 | `config-library` |
| 3 | 2026-01-01 to 2027-01-01 | `config-library` |
| 4 | 2026-01-01 to 2027-01-01 | `config-library` |
| 5 | 2025-12-01 to 2027-01-01 | `config-test-case` |
| 6 | 2026-01-01 to 2027-01-01 | `config-library` |

### Case 1: ElevatedLatestReading

- Folder and patient id: `07a9d0b9-c0a5-445f-8e45-366bae0cda95`
- Exercises: IP, denominator and numerator; one elevated reading (Quantity >=
  140 mm[Hg]); `case` category Elevated.
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 1, DEN 1, DENEX 0, NUMER 1
- Description extension: `cqm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `54` |
| `Age In Range` | `true` |
| `Elevated Threshold` | `140 'mm[Hg]'` |
| `Qualifying Encounters` | `[Encounter(id=fdda15ff-e243-4738-8987-8ffe8f4a60e3)]` |
| `Qualifying Encounter Ids` | `[fdda15ff-e243-4738-8987-8ffe8f4a60e3]` |
| `Total Encounter Minutes` | `60` |
| `Screening Observations` | `[Observation(id=a10f96d9-b017-440b-9c50-3e312eafdc4f)]` |
| `Screened Encounters` | `[Encounter(id=fdda15ff-e243-4738-8987-8ffe8f4a60e3)]` |
| `Unscreened Encounters` | `[]` |
| `Screening Readings` | `[Tuple { ObservationId: a10f96d9-b017-440b-9c50-3e312eafdc4f, Taken: 2026-03-10T09:15:00.000+00:00, Systolic: 152 'mm[Hg]' }]` |
| `Latest Reading` | `Tuple { ObservationId: a10f96d9-b017-440b-9c50-3e312eafdc4f, Taken: 2026-03-10T09:15:00.000+00:00, Systolic: 152 'mm[Hg]' }` |
| `Latest Reading Category` | `Elevated` |
| `Latest Reading Label` | `152 mm[Hg]` |
| `Screening Code Label` | `http://loinc.org 8480-6 (Systolic blood pressure)` |
| `Exclusion Conditions` | `[]` |
| `Initial Population` | `true` |
| `Denominator` | `true` |
| `Denominator Exclusions` | `false` |
| `Numerator` | `true` |
| `Patient` | `Patient(id=07a9d0b9-c0a5-445f-8e45-366bae0cda95)` |

### Case 2: NormalLatestReading

- Folder and patient id: `494d7c79-06fa-4d04-b075-f9b291acb76b`
- Exercises: Denominator without the numerator; a normal reading; `case`
  category Normal.
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 1, DEN 1, DENEX 0, NUMER 0
- Description extension: `cqm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `45` |
| `Age In Range` | `true` |
| `Elevated Threshold` | `140 'mm[Hg]'` |
| `Qualifying Encounters` | `[Encounter(id=c44f9717-0cf2-4e94-81aa-62e54ce6498f)]` |
| `Qualifying Encounter Ids` | `[c44f9717-0cf2-4e94-81aa-62e54ce6498f]` |
| `Total Encounter Minutes` | `45` |
| `Screening Observations` | `[Observation(id=89ea7375-790e-45dc-9d17-dc3e3d4e4365)]` |
| `Screened Encounters` | `[Encounter(id=c44f9717-0cf2-4e94-81aa-62e54ce6498f)]` |
| `Unscreened Encounters` | `[]` |
| `Screening Readings` | `[Tuple { ObservationId: 89ea7375-790e-45dc-9d17-dc3e3d4e4365, Taken: 2026-05-04T14:10:00.000+00:00, Systolic: 118 'mm[Hg]' }]` |
| `Latest Reading` | `Tuple { ObservationId: 89ea7375-790e-45dc-9d17-dc3e3d4e4365, Taken: 2026-05-04T14:10:00.000+00:00, Systolic: 118 'mm[Hg]' }` |
| `Latest Reading Category` | `Normal` |
| `Latest Reading Label` | `118 mm[Hg]` |
| `Screening Code Label` | `http://loinc.org 8480-6 (Systolic blood pressure)` |
| `Exclusion Conditions` | `[]` |
| `Initial Population` | `true` |
| `Denominator` | `true` |
| `Denominator Exclusions` | `false` |
| `Numerator` | `false` |
| `Patient` | `Patient(id=494d7c79-06fa-4d04-b075-f9b291acb76b)` |

### Case 3: AdvancedIllnessExclusion

- Folder and patient id: `001f050d-a754-46db-af9d-ef6c71f41711`
- Exercises: Denominator exclusion through an active advanced illness Condition
  (`overlaps` with the period, open-ended abatement).
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 1, DEN 1, DENEX 1, NUMER 0
- Description extension: `cqm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `63` |
| `Age In Range` | `true` |
| `Elevated Threshold` | `140 'mm[Hg]'` |
| `Qualifying Encounters` | `[Encounter(id=8bd7a548-2355-4291-bf85-66856925daf5)]` |
| `Qualifying Encounter Ids` | `[8bd7a548-2355-4291-bf85-66856925daf5]` |
| `Total Encounter Minutes` | `30` |
| `Screening Observations` | `[Observation(id=ee4c792c-21ac-42a1-8b38-3dfa9862153e)]` |
| `Screened Encounters` | `[Encounter(id=8bd7a548-2355-4291-bf85-66856925daf5)]` |
| `Unscreened Encounters` | `[]` |
| `Screening Readings` | `[Tuple { ObservationId: ee4c792c-21ac-42a1-8b38-3dfa9862153e, Taken: 2026-02-02T10:05:00.000+00:00, Systolic: 126 'mm[Hg]' }]` |
| `Latest Reading` | `Tuple { ObservationId: ee4c792c-21ac-42a1-8b38-3dfa9862153e, Taken: 2026-02-02T10:05:00.000+00:00, Systolic: 126 'mm[Hg]' }` |
| `Latest Reading Category` | `Normal` |
| `Latest Reading Label` | `126 mm[Hg]` |
| `Screening Code Label` | `http://loinc.org 8480-6 (Systolic blood pressure)` |
| `Exclusion Conditions` | `[Condition(id=d4e4fbc9-fe2d-4110-bd9f-ad16d97bc0d8)]` |
| `Initial Population` | `true` |
| `Denominator` | `true` |
| `Denominator Exclusions` | `true` |
| `Numerator` | `false` |
| `Patient` | `Patient(id=001f050d-a754-46db-af9d-ef6c71f41711)` |

### Case 4: TooYoung

- Folder and patient id: `3b653007-c64c-4fed-951c-e8469b92e87b`
- Exercises: Age 13, outside 18-75: not in the IP even though encounter and
  reading qualify; `Age In Range` false.
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 0, DEN 0, DENEX 0, NUMER 0
- Description extension: `cqfm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `13` |
| `Age In Range` | `false` |
| `Elevated Threshold` | `140 'mm[Hg]'` |
| `Qualifying Encounters` | `[Encounter(id=257526e7-2ed4-4967-ae4e-1a856e828768)]` |
| `Qualifying Encounter Ids` | `[257526e7-2ed4-4967-ae4e-1a856e828768]` |
| `Total Encounter Minutes` | `30` |
| `Screening Observations` | `[Observation(id=412edaea-42d8-44cb-b819-b04eb3c23479)]` |
| `Screened Encounters` | `[Encounter(id=257526e7-2ed4-4967-ae4e-1a856e828768)]` |
| `Unscreened Encounters` | `[]` |
| `Screening Readings` | `[Tuple { ObservationId: 412edaea-42d8-44cb-b819-b04eb3c23479, Taken: 2026-04-14T11:05:00.000+00:00, Systolic: 150 'mm[Hg]' }]` |
| `Latest Reading` | `Tuple { ObservationId: 412edaea-42d8-44cb-b819-b04eb3c23479, Taken: 2026-04-14T11:05:00.000+00:00, Systolic: 150 'mm[Hg]' }` |
| `Latest Reading Category` | `Elevated` |
| `Latest Reading Label` | `150 mm[Hg]` |
| `Screening Code Label` | `http://loinc.org 8480-6 (Systolic blood pressure)` |
| `Exclusion Conditions` | `[]` |
| `Initial Population` | `false` |
| `Denominator` | `false` |
| `Denominator Exclusions` | `false` |
| `Numerator` | `false` |
| `Patient` | `Patient(id=3b653007-c64c-4fed-951c-e8469b92e87b)` |

### Case 5: EncounterBeforePeriod

- Folder and patient id: `7050aaee-eadf-48f8-94f1-29bb335b2114`
- Exercises: Boundary: the encounter ends 30 minutes before the library-tier
  period. Uses the test-case parameter override.
- Parameter source: `config-test-case`
- Expected counts (MeasureReport): IP 1, DEN 1, DENEX 0, NUMER 0
- Description extension: `cqfm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `35` |
| `Age In Range` | `true` |
| `Elevated Threshold` | `140 'mm[Hg]'` |
| `Qualifying Encounters` | `[Encounter(id=4bd188cf-7c09-4b87-a6a1-1338a053e884)]` |
| `Qualifying Encounter Ids` | `[4bd188cf-7c09-4b87-a6a1-1338a053e884]` |
| `Total Encounter Minutes` | `90` |
| `Screening Observations` | `[Observation(id=fb49c294-cdf1-4a36-87e6-3d434d6b0f5f)]` |
| `Screened Encounters` | `[Encounter(id=4bd188cf-7c09-4b87-a6a1-1338a053e884)]` |
| `Unscreened Encounters` | `[]` |
| `Screening Readings` | `[Tuple { ObservationId: fb49c294-cdf1-4a36-87e6-3d434d6b0f5f, Taken: 2025-12-31T22:10:00.000+00:00, Systolic: 130 'mm[Hg]' }]` |
| `Latest Reading` | `Tuple { ObservationId: fb49c294-cdf1-4a36-87e6-3d434d6b0f5f, Taken: 2025-12-31T22:10:00.000+00:00, Systolic: 130 'mm[Hg]' }` |
| `Latest Reading Category` | `Normal` |
| `Latest Reading Label` | `130 mm[Hg]` |
| `Screening Code Label` | `http://loinc.org 8480-6 (Systolic blood pressure)` |
| `Exclusion Conditions` | `[]` |
| `Initial Population` | `true` |
| `Denominator` | `true` |
| `Denominator Exclusions` | `false` |
| `Numerator` | `false` |
| `Patient` | `Patient(id=7050aaee-eadf-48f8-94f1-29bb335b2114)` |

#### Case 5 without the test-case override

Parameter source `config-library` (2026 period). Not run by the suite;
check it by running the library on this patient with the 2026 period.

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `35` |
| `Age In Range` | `true` |
| `Elevated Threshold` | `140 'mm[Hg]'` |
| `Qualifying Encounters` | `[]` |
| `Qualifying Encounter Ids` | `[]` |
| `Total Encounter Minutes` | `null` |
| `Screening Observations` | `[]` |
| `Screened Encounters` | `[]` |
| `Unscreened Encounters` | `[]` |
| `Screening Readings` | `[]` |
| `Latest Reading` | `null` |
| `Latest Reading Category` | `No reading` |
| `Latest Reading Label` | `none` |
| `Screening Code Label` | `http://loinc.org 8480-6 (Systolic blood pressure)` |
| `Exclusion Conditions` | `[]` |
| `Initial Population` | `false` |
| `Denominator` | `false` |
| `Denominator Exclusions` | `false` |
| `Numerator` | `false` |
| `Patient` | `Patient(id=7050aaee-eadf-48f8-94f1-29bb335b2114)` |

### Case 6: TwoReadingsLatestElevated

- Folder and patient id: `ed0980e0-d548-4411-91f5-eae9f57862cc`
- Exercises: Two encounters and two readings, stored newest first; `sort by`
  plus `Last` must pick the later (elevated) reading.
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 1, DEN 1, DENEX 0, NUMER 1
- Description extension: `cqm-testCaseDescription` (multi-line markdown)

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `70` |
| `Age In Range` | `true` |
| `Elevated Threshold` | `140 'mm[Hg]'` |
| `Qualifying Encounters` | `[Encounter(id=19d3da02-d5b8-475e-bafb-991efe3d9671), Encounter(id=923575c5-871f-4c0a-9906-fc2f1d0483ef)]` |
| `Qualifying Encounter Ids` | `[19d3da02-d5b8-475e-bafb-991efe3d9671, 923575c5-871f-4c0a-9906-fc2f1d0483ef]` |
| `Total Encounter Minutes` | `130` |
| `Screening Observations` | `[Observation(id=80eadeff-12f0-4807-be39-b195a2c86a5e), Observation(id=8d69d85c-cce6-4491-af27-cf5723c90c78)]` |
| `Screened Encounters` | `[Encounter(id=19d3da02-d5b8-475e-bafb-991efe3d9671), Encounter(id=923575c5-871f-4c0a-9906-fc2f1d0483ef)]` |
| `Unscreened Encounters` | `[]` |
| `Screening Readings` | `[Tuple { ObservationId: 80eadeff-12f0-4807-be39-b195a2c86a5e, Taken: 2026-02-10T08:30:00.000+00:00, Systolic: 132 'mm[Hg]' }, Tuple { ObservationId: 8d69d85c-cce6-4491-af27-cf5723c90c78, Taken: 2026-10-05T13:10:00.000+00:00, Systolic: 151 'mm[Hg]' }]` |
| `Latest Reading` | `Tuple { ObservationId: 8d69d85c-cce6-4491-af27-cf5723c90c78, Taken: 2026-10-05T13:10:00.000+00:00, Systolic: 151 'mm[Hg]' }` |
| `Latest Reading Category` | `Elevated` |
| `Latest Reading Label` | `151 mm[Hg]` |
| `Screening Code Label` | `http://loinc.org 8480-6 (Systolic blood pressure)` |
| `Exclusion Conditions` | `[]` |
| `Initial Population` | `true` |
| `Denominator` | `true` |
| `Denominator Exclusions` | `false` |
| `Numerator` | `true` |
| `Patient` | `Patient(id=ed0980e0-d548-4411-91f5-eae9f57862cc)` |

## SampleCommon

Library `SampleCommon` version `1.0.0`. It has no test cases, so the CQL
Explorer hides it when "hide libraries with no test cases" is on. It
defines functions only; there is nothing to evaluate. Functions:

| Function | Notes |
| --- | --- |
| `IsInRange(value Integer, low Integer, high Integer)` | Boolean. `IsInRange(18, 18, 75)` is `true`. |
| `FormatReading(reading System.Quantity)` | String. `FormatReading(152 'mm[Hg]')` is `152 mm[Hg]`. Overloaded. |
| `FormatReading(reading System.Code)` | String. A Code with system `http://loinc.org`, code `8480-6` and display `Systolic blood pressure` gives `http://loinc.org 8480-6 (Systolic blood pressure)`. Overloaded. |
| `EffectiveStart(obs FHIR.Observation)` | Fluent. DateTime start of `effective[x]`, or null. |
| `DurationInMinutes(period Interval<DateTime>)` | Integer minutes in the interval; null when a boundary is null. |

## CMS2FHIRSampleDebug

Library `CMS2FHIRSampleDebug` version `1.0.0`. A fixture for the CQL debugger
(VS Code debug UI and Debug Console, and the cql-mcp `cql_debug_*` tools). Three
test cases under `input/tests/measure/CMS2FHIRSampleDebug/`, with a suite-level
`Group-CMS2FHIRSampleDebug.json` and `.madie`. Each case has one
MeasureReport (IP, DEN, NUMER; no DENEX group).

What the library has for debugging:

- Multi-line defines, so line breakpoints can sit on inner lines: `Age At
  Period Start`, `Age In Range`, `Qualifying Encounters`, `Visit Labels`,
  `Peak Label`.
- Local functions, one calling another: `IsLongVisit` calls
  `EncounterMinutes`, and `IsElevated` calls `SystolicOf`.
- Cross-library calls into `SampleCommon`: `IsInRange` (from `Age In Range`),
  `DurationInMinutes` (from `EncounterMinutes`) and `FormatReading` (from
  `Peak Label`).
- A deep query, `Elevated Visit Summaries`: a `let` with a nested query
  (`Max([Observation] P where ... return ...)`), a `with` whose source is a
  filtered retrieve, a second `with` over another define, `where`, a Tuple
  `return` and `sort by`.

Functions are not defines, so they have no row in the tables. The tables list
every define in source order. Parameter source is `config-library` for every
case when run as a suite (see `input/tests/config.jsonc`, which pins `Z`). The
CQL default of `Measurement Period` has no UTC offset. The debug walkthrough
below uses that default, because `cql_debug_start` with `parameters` hangs (see
the known issues at the end).

Parameter tiers:

| Case | Measurement Period | Source |
| --- | --- | --- |
| 1 | 2026-01-01 to 2027-01-01 | `config-library` |
| 2 | 2026-01-01 to 2027-01-01 | `config-library` |
| 3 | 2026-01-01 to 2027-01-01 | `config-library` |

### Debug Case 1: LongVisitElevated

- Folder and patient id: `0ac25cfd-19d1-4539-9fd5-b476cae73cde`
- Exercises: IP, denominator and numerator. A 60 minute visit with two
  readings (152 and 128); the peak is 152.
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 1, DEN 1, NUMER 1
- Description extension: `cqm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `54` |
| `Age In Range` | `true` |
| `Qualifying Encounters` | `[Encounter(id=ce64ffd7-46ff-48b3-80f4-c20fde76cd14)]` |
| `Long Visits` | `[Encounter(id=ce64ffd7-46ff-48b3-80f4-c20fde76cd14)]` |
| `Visit Labels` | `[ce64ffd7-46ff-48b3-80f4-c20fde76cd14: 60 min]` |
| `Elevated Visit Summaries` | `[Tuple { EncounterId: ce64ffd7-46ff-48b3-80f4-c20fde76cd14, Minutes: 60, Peak: 152 }]` |
| `Peak Label` | `152 mm[Hg]` |
| `Initial Population` | `true` |
| `Denominator` | `true` |
| `Numerator` | `true` |
| `Patient` | `Patient(id=0ac25cfd-19d1-4539-9fd5-b476cae73cde)` |

### Debug Case 2: ShortVisitElevated

- Folder and patient id: `91501b09-a60f-44ea-a735-5b3c83e8c8b6`
- Exercises: denominator without the numerator. The one visit lasts 20 minutes
  and has an elevated reading (148), but `with "Long Visits"` filters the
  visit out.
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 1, DEN 1, NUMER 0
- Description extension: `cqm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `45` |
| `Age In Range` | `true` |
| `Qualifying Encounters` | `[Encounter(id=a638d423-e10b-4238-8d85-a5f11bb6125a)]` |
| `Long Visits` | `[]` |
| `Visit Labels` | `[a638d423-e10b-4238-8d85-a5f11bb6125a: 20 min]` |
| `Elevated Visit Summaries` | `[]` |
| `Peak Label` | `none` |
| `Initial Population` | `true` |
| `Denominator` | `true` |
| `Numerator` | `false` |
| `Patient` | `Patient(id=91501b09-a60f-44ea-a735-5b3c83e8c8b6)` |

### Debug Case 3: TooYoung

- Folder and patient id: `a1c4f02a-d839-40e9-8c4a-51ffb848da54`
- Exercises: not in the initial population (age 15). A 45 minute visit with a
  150 reading still shows up in the query defines.
- Parameter source: `config-library`
- Expected counts (MeasureReport): IP 0, DEN 0, NUMER 0
- Description extension: `cqm-testCaseDescription`

| Define | Expected value |
| --- | --- |
| `Age At Period Start` | `15` |
| `Age In Range` | `false` |
| `Qualifying Encounters` | `[Encounter(id=d3556409-e24d-444e-9bcf-ba83600a3bf3)]` |
| `Long Visits` | `[Encounter(id=d3556409-e24d-444e-9bcf-ba83600a3bf3)]` |
| `Visit Labels` | `[d3556409-e24d-444e-9bcf-ba83600a3bf3: 45 min]` |
| `Elevated Visit Summaries` | `[Tuple { EncounterId: d3556409-e24d-444e-9bcf-ba83600a3bf3, Minutes: 45, Peak: 150 }]` |
| `Peak Label` | `150 mm[Hg]` |
| `Initial Population` | `false` |
| `Denominator` | `false` |
| `Numerator` | `false` |
| `Patient` | `Patient(id=a1c4f02a-d839-40e9-8c4a-51ffb848da54)` |

### Debug walkthrough

Observed with cql-mcp `cql_debug_*` tools (language server 5.1.0). Line numbers
are 1-indexed lines of `input/cql/CMS2FHIRSampleDebug.cql`, or of
`input/cql/SampleCommon.cql` where stated. A stop is written as `frame name`,
`file:line:column-endLine:endColumn` of `topFrame`. The tools need the content
project as the working directory (the MCP server is started with
`CQL_MCP_WORKSPACE` set to it). `cql_debug_start` is given `testCaseDir` (the
case folder) and `breakpoints`; the first `cql_debug_continue` returns the first
stop. Breakpoints on a library other than `cqlFile` are set after start with
`cql_debug_set_breakpoints` (its `lines` replace that file's earlier ones).
The language server stops at the start of every sub-expression on a
breakpoint line, not once per line, so one line can produce several stops.

Session A, case 1 (`0ac25cfd-19d1-4539-9fd5-b476cae73cde`):

1. Start with `breakpoints: [49]` (`"Age At Period Start",` inside the
   multi-line `Age In Range`), then continue. Stop: `Age In Range`,
   `CMS2FHIRSampleDebug.cql:49:5-49:26`, reason `breakpoint`. Scopes:
   `Parameters`, `Locals`, `Resolved Defines`, `Test Case`. `Locals` is empty.
   `Test Case` lists 5 resources (Encounter, MeasureReport, 2 Observations,
   Patient). Evaluate `"Age At Period Start"` gives `54`.
2. Set a breakpoint on `SampleCommon.cql` line 18 (the `IsInRange` body), then
   step in. Cross-library stop: `IsInRange`, `SampleCommon.cql:18:3-18:33`,
   reason `step`. `Locals`: `value=54`, `low=18`, `high=75`. Evaluate
   `value >= low and value <= high` gives `true`.
3. Step out. Stop: `Denominator`, `CMS2FHIRSampleDebug.cql:107:3-107:23`
   (back in the calling library).
4. Set `breakpoints` on `CMS2FHIRSampleDebug.cql` to line 78
   (`return "SystolicOf"(P).value`, an inner line of the nested query inside
   `let Peak`), then continue. Stop: `Elevated Visit Summaries`,
   `CMS2FHIRSampleDebug.cql:78:18-78:39`. `Locals`: `Minutes=60`, `Peak=null`
   (`Peak` is not computed yet), plus `E` and `P`. Evaluate `Minutes` gives
   `60`, `"IsLongVisit"(E)` gives `true`, `"EncounterMinutes"(E)` gives `60`.
5. Step in three times (function step-in):
   1. `Elevated Visit Summaries`, `CMS2FHIRSampleDebug.cql:78:18-78:33` (the
      call `"SystolicOf"(P)`).
   2. `Elevated Visit Summaries`, `CMS2FHIRSampleDebug.cql:1:1-1:1` (a
      synthetic stop with no real location, see the known issues).
   3. `SystolicOf`, `CMS2FHIRSampleDebug.cql:37:3-37:51`, the function body
      (line 37). Evaluate `O.status.value` gives `'final'`.
6. Step out. Stop: `Elevated Visit Summaries`,
   `CMS2FHIRSampleDebug.cql:76:11-77:52`, the `where` of the next `P`.
7. Set breakpoints on `SampleCommon.cql` lines 25 and 51 and on
   `CMS2FHIRSampleDebug.cql` line 111, then continue until a stop lands in
   `SampleCommon.cql`. First such stop: `DurationInMinutes`,
   `SampleCommon.cql:51:3-51:52` (called from `EncounterMinutes`, which the
   `Minutes` `let` calls). `Locals` has `period` =
   `[@2026-03-10T09:00:00.000+00:00, @2026-03-10T10:00:00.000+00:00]`.
   Evaluate `minutes between start of period and end of period` gives `60`.
8. Continue until the frame is `FormatReading`: `FormatReading`,
   `SampleCommon.cql:25:3-25:47` (from `Peak Label`, the Quantity overload).
   Evaluate `reading.value` gives `152` and `reading.unit` gives `'mm[Hg]'`.
   Then `cql_debug_stop`.

Session B, case 2 (`91501b09-a60f-44ea-a735-5b3c83e8c8b6`), a function calling a
function:

1. Start with `breakpoints: [62]` (`where "IsLongVisit"(E)` in `Long Visits`),
   then continue. Stop: `Long Visits`, `CMS2FHIRSampleDebug.cql:62:5-62:27`.
   Evaluate `E.id.value` gives `'a638d423-e10b-4238-8d85-a5f11bb6125a'`,
   `"EncounterMinutes"(E)` gives `20`, `"IsLongVisit"(E)` gives `false`.
2. Step in. Stop: `Long Visits`, `CMS2FHIRSampleDebug.cql:1:1-1:1`
   (synthetic).
3. Step in. Stop: `IsLongVisit`, `CMS2FHIRSampleDebug.cql:34:3-34:30`
   (the function body, line 34).
4. Step in. Stop: `IsLongVisit`, `CMS2FHIRSampleDebug.cql:34:3-34:24`
   (the call `"EncounterMinutes"(E)`).
5. Step in. Stop: `IsLongVisit`, `CMS2FHIRSampleDebug.cql:1:1-1:1`
   (synthetic).
6. Step in. Stop: `EncounterMinutes`, `CMS2FHIRSampleDebug.cql:29:3-31:4`
   (the nested function, lines 29-31).
7. Step out. Stop: `IsLongVisit`, `CMS2FHIRSampleDebug.cql:34:28-34:30`
   (the literal `30`, after the call returned).
8. Continue. Result `{"event":"terminated"}`; the session ends by itself. A
   further `cql_debug_continue` is an error: `debug session not active; call
   cql_debug_start first`.

Session C, case 2 with `breakpoints: [86]` (the `such that` of `with "Long
Visits"`, never reached because `Long Visits` is empty): continue returns
`event: terminated` with a note starting `terminated without stopping: no
breakpoint was hit`.

Session D, case 3 with `breakpoints: []`: continue returns
`{"event":"terminated","note":"terminated (no breakpoints set)"}`. Without
breakpoints the run finishes during `cql_debug_start`, so
`cql_debug_set_breakpoints` right after start fails with `DAP socket closed`.

Debugger known issues found while writing this walkthrough (reported, not
worked around):

- `cql_debug_start` with `parameters` (array or object form, with or without a
  UTC offset) leaves the debuggee hung: the first `cql_debug_continue` returns
  `{"event":"timeout"}` and no stop ever arrives. The same happens with the
  flagship library. Without `parameters` the CQL default is used and stops work.
- Some stops report `line 1, column 1` (1:1-1:1) inside a function or define:
  an implicit node (such as the conversion around a call) with no locator.
- `Locals` in a frame includes variables of other defines' queries (for
  example `E`, `Minutes`, `Peak` appear in a `SampleCommon` frame and in the
  `Long Visits` frame).
- In a `FormatReading` frame the local `reading` is typed `System.Code` even
  though the Quantity overload is running, and an expression such as
  `ToString(reading.value)` fails with `Member value not found for type
  System.Code`. Plain `reading.value` and `reading.unit` evaluate correctly.

## ParametersSample

Library `ParametersSample` version `1.0.0`. Four library-style test cases under
`input/tests/library/ParametersSample/`, each a Patient plus a MeasureReport
that carries the case description. The library
declares one parameter of every practical CQL type, each echoed by an
`Echo ...` define, and derives a few more defines from them. The cases differ
in which `input/tests/config.jsonc` tier wins for each parameter.

### Parameter tiers and precedence

Precedence, lowest to highest (verified by the four cases below):

1. CQL default (reported nowhere, see below).
2. Global tier: an entry with no `library` field. Applies to every library.
3. Library tier: `parameters` of a block whose `library` matches. A block
   with no `version` matches every version. A block with `version` matches
   only when it equals the library's declared version exactly (`1.0.0`).
4. Test case tier: `testCases.<patient id>` of any matching block. It beats
   the library tier of every block, whichever block comes first in the file.

Between the version-less and version-pinned blocks the rule is simply "later
entry wins": all matching blocks are concatenated in file order and the last
entry for a name is kept. A version pin is not more specific than a
version-less block, it only filters. Case 4 shows it for the test case tier:
`Threshold` is `40` in the version-less block and `41` in the later pinned
block, and 41 wins. Reversing the order of the two blocks in the file would
make 40 win.

The block pinned to the non-matching version `2.0.0` contributes nothing:
no `999` or `555` value appears anywhere below.

How to read the matrix and the define tables:

- Each matrix cell is the value the `Echo` define printed, then the
  parameter source as reported in `parametersApplied` for that case alone.
- Sources are `config-global`, `config-library` (both the version-less and
  the version-pinned library blocks report it) and `config-test-case`.
- `default` means the parameter does not appear in `parametersApplied`: the
  CQL default was used (or null when there is none). The tools never report
  a `default` entry themselves; the label is this file's convention.
- `parametersApplied` of a whole-suite run is de-duplicated by name and
  source across all cases, so it cannot show which case got what. Run the
  suite with the other cases excluded (`excludeTestCases`) to get the
  per-case view. `verify.mjs` does exactly that.
- `Never Overridden` has a CQL default and no config entry anywhere, so it
  is always `7` with source `default`.
- `No Default` is declared without a default and has no config entry. The
  LS accepts it, and it is `null` (the `No Default Or Fallback` define
  returns `-1` through `Coalesce`).
- `Global Only Note` comes from the global tier only. The global tier uses
  names that exist only in `ParametersSample` (`Global Only Note`, `Ratio`,
  `Label`). The global entries are still passed to every library, and
  `CMS10FHIRSampleScreening`, which declares none of them, ignores them and
  gives unchanged results. They do add three `config-global` rows to that
  library's suite-level `parametersApplied`.
- `Ratio` is `0.1` in the global tier and `0.25` in the library tier, so the
  library tier wins. `Label` goes through all four levels (global
  `'global'`, library `'library'`, pinned `'pinned-1.0.0'`, test case).
- Dates and DateTimes are printed in UTC (`+00:00`). The CQL defaults and
  all config DateTimes carry an explicit `Z`.
- Printed intervals with an open end show the end point already stepped back
  to its predecessor but still with `)`: the config value
  `Interval[@2026-06-01, @2026-07-01)` prints as `[2026-06-01, 2026-06-30)`.
  This is how the LS prints it (`Window Days` uses the CQL semantics and
  gives 29). Compare these printed forms as is.

Tool behavior found while building this batch:

- A config value that cannot be evaluated drops ALL config parameters for
  that run, not only the bad one. The LS evaluates every value of a run in
  one throw-away CQL library; if that fails it logs a warning and runs with
  no overrides at all, so every parameter silently falls back to its CQL
  default. For example `Code '8462-4' from "LOINC"` fails there (the
  codesystem is not declared in the throw-away library). Write `Code` and
  `Concept` values as instance selectors, as `config.jsonc` does for case 3.
- `cql-config.schema.json` lists only String, Integer, Decimal, Boolean,
  DateTime, Date, Time, `Interval<DateTime>`, `Interval<Date>` and Quantity
  as `type` values. `Long`, `Code`, `Concept`, `Interval<Integer>`, `List<...>`
  and `Tuple` work in the LS and cql-mcp but editors flag them. The LS only
  special-cases the schema's types; any other value is evaluated from the
  literal.
- The schema also lacks `resultFormat`, and describes `testCasesToExclude`
  as objects with library, testCase and reason (the flagship file uses `[]`).
- Library-style cases have no populations, so each case carries a minimal
  MeasureReport (`MeasureReport-<uuid>.json`) next to its Patient. vscode-cql
  reads a case title only from a MeasureReport, so the MeasureReport holds the
  description (`cqm-testCaseDescription`, `valueMarkdown`) and the patient id
  (contained Parameters `subject`). It has `status`, `type` `individual`,
  `period`, a `subject` reference and the `measure` canonical
  `http://fhir.org/guides/cqf/cql-test-content/Measure/ParametersSample`, and
  no `group`. The MeasureReport is loaded as data but no define reads it, so
  the expected values below are unchanged. The Patient carries no extension.

Parameter source matrix (case by parameter):

| Parameter | Case 1 | Case 2 | Case 3 | Case 4 |
| --- | --- | --- | --- | --- |
| `Enabled` | `false` config-library | `false` config-library | `false` config-library | `false` config-library |
| `Threshold` | `20` config-library | `30` config-test-case | `20` config-library | `41` config-test-case |
| `Big Count` | `7000000000` config-library | `7000000000` config-library | `7000000000` config-library | `7000000000` config-library |
| `Ratio` | `0.25` config-library | `0.25` config-library | `0.25` config-library | `0.25` config-library |
| `Label` | `pinned-1.0.0` config-library | `case-B-library-block` config-test-case | `case-C-pinned-block` config-test-case | `case-D-library-block` config-test-case |
| `Start Date` | `2026-06-15` config-library | `2026-06-15` config-library | `2026-06-15` config-library | `2026-06-15` config-library |
| `Start Instant` | `2026-03-01T08:30:00.000+00:00` default | `2026-03-01T08:30:00.000+00:00` default | `2026-06-15T10:00:00.000+00:00` config-test-case | `2026-03-01T08:30:00.000+00:00` default |
| `Opening Time` | `T09:00:00.000` default | `T09:00:00.000` default | `T07:30:00.000` config-test-case | `T09:00:00.000` default |
| `Dose` | `5 'mg'` default | `12.5 'mg'` config-test-case | `5 'mg'` default | `5 'mg'` default |
| `Primary Code` | `Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }` default | `Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }` default | `Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }` config-test-case | `Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }` default |
| `Primary Concept` | `Concept { codes: [Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }, Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }] }` default | `Concept { codes: [Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }, Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }] }` default | `Concept { codes: [Code { code: 8462-4, system: http://loinc.org, version: null, display: null }] }` config-test-case | `Concept { codes: [Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }, Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }] }` default |
| `Age Band` | `[21, 65]` config-library | `[21, 65]` config-library | `[21, 65]` config-library | `[21, 65]` config-library |
| `Date Window` | `[2026-01-01, 2026-12-31)` default | `[2026-01-01, 2026-12-31)` default | `[2026-06-01, 2026-06-30)` config-test-case | `[2026-01-01, 2026-12-31)` default |
| `Instant Window` | `[2026-01-01T00:00:00.000+00:00, 2026-12-31T23:59:59.999+00:00)` default | `[2026-01-01T00:00:00.000+00:00, 2026-12-31T23:59:59.999+00:00)` default | `[2026-06-01T00:00:00.000+00:00, 2026-06-30T23:59:59.999+00:00)` config-test-case | `[2026-01-01T00:00:00.000+00:00, 2026-12-31T23:59:59.999+00:00)` default |
| `Allowed Labels` | `[gamma, delta, pinned-1.0.0]` config-library | `[gamma, delta, pinned-1.0.0]` config-library | `[gamma, delta, pinned-1.0.0]` config-library | `[gamma, delta, pinned-1.0.0]` config-library |
| `Allowed Counts` | `[1, 2, 3]` default | `[1, 2, 3]` default | `[10, 20]` config-test-case | `[1, 2, 3]` default |
| `Settings` | `Tuple { Mode: strict, Retries: 3 }` default | `Tuple { Mode: strict, Retries: 3 }` default | `Tuple { Mode: lenient, Retries: 9 }` config-test-case | `Tuple { Mode: strict, Retries: 3 }` default |
| `Global Only Note` | `from-global` config-global | `from-global` config-global | `from-global` config-global | `from-global` config-global |
| `Never Overridden` | `7` default | `7` default | `7` default | `7` default |
| `No Default` | `null` default | `null` default | `null` default | `null` default |

### Case 1: DefaultsAndTiers

- Folder and patient id: `5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e01`
- Exercises: No test-case entry applies. A test-case entry exists only under
  the non-matching 2.0.0 block and is ignored. Shows default, global,
  library and version-pinned tiers.
- Description extension: `cqm-testCaseDescription` on the MeasureReport

| Define | Expected value |
| --- | --- |
| `Echo Enabled` | `false` |
| `Echo Threshold` | `20` |
| `Echo Big Count` | `7000000000` |
| `Echo Ratio` | `0.25` |
| `Echo Label` | `pinned-1.0.0` |
| `Echo Start Date` | `2026-06-15` |
| `Echo Start Instant` | `2026-03-01T08:30:00.000+00:00` |
| `Echo Opening Time` | `T09:00:00.000` |
| `Echo Dose` | `5 'mg'` |
| `Echo Primary Code` | `Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }` |
| `Echo Primary Concept` | `Concept { codes: [Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }, Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }] }` |
| `Echo Age Band` | `[21, 65]` |
| `Echo Date Window` | `[2026-01-01, 2026-12-31)` |
| `Echo Instant Window` | `[2026-01-01T00:00:00.000+00:00, 2026-12-31T23:59:59.999+00:00)` |
| `Echo Allowed Labels` | `[gamma, delta, pinned-1.0.0]` |
| `Echo Allowed Counts` | `[1, 2, 3]` |
| `Echo Settings` | `Tuple { Mode: strict, Retries: 3 }` |
| `Echo Global Only Note` | `from-global` |
| `Echo Never Overridden` | `7` |
| `Echo No Default` | `null` |
| `Threshold Doubled` | `40` |
| `Big Count Plus One` | `7000000001` |
| `Ratio Of Threshold` | `5.00` |
| `Dose Doubled` | `10 'mg'` |
| `Label In Allowed` | `true` |
| `Allowed Counts Sum` | `6` |
| `Threshold In Counts` | `false` |
| `Age At Start Date` | `36` |
| `Age In Band` | `true` |
| `Start Date In Window` | `true` |
| `Start Instant In Window` | `true` |
| `Window Days` | `364` |
| `Settings Mode Retries` | `strict:3` |
| `Primary Code In Concept` | `true` |
| `No Default Or Fallback` | `-1` |
| `Patient` | `Patient(id=5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e01)` |

### Case 2: CaseOverrideLibraryBlock

- Folder and patient id: `5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e02`
- Exercises: Test-case entries in the version-less library block beat the
  library and version-pinned tiers.
- Description extension: `cqm-testCaseDescription` on the MeasureReport

| Define | Expected value |
| --- | --- |
| `Echo Enabled` | `false` |
| `Echo Threshold` | `30` |
| `Echo Big Count` | `7000000000` |
| `Echo Ratio` | `0.25` |
| `Echo Label` | `case-B-library-block` |
| `Echo Start Date` | `2026-06-15` |
| `Echo Start Instant` | `2026-03-01T08:30:00.000+00:00` |
| `Echo Opening Time` | `T09:00:00.000` |
| `Echo Dose` | `12.5 'mg'` |
| `Echo Primary Code` | `Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }` |
| `Echo Primary Concept` | `Concept { codes: [Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }, Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }] }` |
| `Echo Age Band` | `[21, 65]` |
| `Echo Date Window` | `[2026-01-01, 2026-12-31)` |
| `Echo Instant Window` | `[2026-01-01T00:00:00.000+00:00, 2026-12-31T23:59:59.999+00:00)` |
| `Echo Allowed Labels` | `[gamma, delta, pinned-1.0.0]` |
| `Echo Allowed Counts` | `[1, 2, 3]` |
| `Echo Settings` | `Tuple { Mode: strict, Retries: 3 }` |
| `Echo Global Only Note` | `from-global` |
| `Echo Never Overridden` | `7` |
| `Echo No Default` | `null` |
| `Threshold Doubled` | `60` |
| `Big Count Plus One` | `7000000001` |
| `Ratio Of Threshold` | `7.50` |
| `Dose Doubled` | `25.0 'mg'` |
| `Label In Allowed` | `false` |
| `Allowed Counts Sum` | `6` |
| `Threshold In Counts` | `false` |
| `Age At Start Date` | `41` |
| `Age In Band` | `true` |
| `Start Date In Window` | `true` |
| `Start Instant In Window` | `true` |
| `Window Days` | `364` |
| `Settings Mode Retries` | `strict:3` |
| `Primary Code In Concept` | `true` |
| `No Default Or Fallback` | `-1` |
| `Patient` | `Patient(id=5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e02)` |

### Case 3: CaseOverridePinnedBlock

- Folder and patient id: `5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e03`
- Exercises: Test-case entries in the version-pinned 1.0.0 block, one per CQL
  type the LS can evaluate (DateTime, Time, Code, Concept, `Interval<Date>`,
  `Interval<DateTime>`, `List<Integer>`, Tuple).
- Description extension: `cqm-testCaseDescription` on the MeasureReport

| Define | Expected value |
| --- | --- |
| `Echo Enabled` | `false` |
| `Echo Threshold` | `20` |
| `Echo Big Count` | `7000000000` |
| `Echo Ratio` | `0.25` |
| `Echo Label` | `case-C-pinned-block` |
| `Echo Start Date` | `2026-06-15` |
| `Echo Start Instant` | `2026-06-15T10:00:00.000+00:00` |
| `Echo Opening Time` | `T07:30:00.000` |
| `Echo Dose` | `5 'mg'` |
| `Echo Primary Code` | `Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }` |
| `Echo Primary Concept` | `Concept { codes: [Code { code: 8462-4, system: http://loinc.org, version: null, display: null }] }` |
| `Echo Age Band` | `[21, 65]` |
| `Echo Date Window` | `[2026-06-01, 2026-06-30)` |
| `Echo Instant Window` | `[2026-06-01T00:00:00.000+00:00, 2026-06-30T23:59:59.999+00:00)` |
| `Echo Allowed Labels` | `[gamma, delta, pinned-1.0.0]` |
| `Echo Allowed Counts` | `[10, 20]` |
| `Echo Settings` | `Tuple { Mode: lenient, Retries: 9 }` |
| `Echo Global Only Note` | `from-global` |
| `Echo Never Overridden` | `7` |
| `Echo No Default` | `null` |
| `Threshold Doubled` | `40` |
| `Big Count Plus One` | `7000000001` |
| `Ratio Of Threshold` | `5.00` |
| `Dose Doubled` | `10 'mg'` |
| `Label In Allowed` | `false` |
| `Allowed Counts Sum` | `30` |
| `Threshold In Counts` | `true` |
| `Age At Start Date` | `25` |
| `Age In Band` | `true` |
| `Start Date In Window` | `true` |
| `Start Instant In Window` | `true` |
| `Window Days` | `29` |
| `Settings Mode Retries` | `lenient:9` |
| `Primary Code In Concept` | `true` |
| `No Default Or Fallback` | `-1` |
| `Patient` | `Patient(id=5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e03)` |

### Case 4: CaseOverrideBothBlocks

- Folder and patient id: `5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e04`
- Exercises: Test-case entries for Threshold in both blocks: the later block
  in the file (version-pinned) wins. The version-less block's test-case
  Label still beats the pinned library-tier Label.
- Description extension: `cqm-testCaseDescription` on the MeasureReport

| Define | Expected value |
| --- | --- |
| `Echo Enabled` | `false` |
| `Echo Threshold` | `41` |
| `Echo Big Count` | `7000000000` |
| `Echo Ratio` | `0.25` |
| `Echo Label` | `case-D-library-block` |
| `Echo Start Date` | `2026-06-15` |
| `Echo Start Instant` | `2026-03-01T08:30:00.000+00:00` |
| `Echo Opening Time` | `T09:00:00.000` |
| `Echo Dose` | `5 'mg'` |
| `Echo Primary Code` | `Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }` |
| `Echo Primary Concept` | `Concept { codes: [Code { code: 8480-6, system: http://loinc.org, version: null, display: Systolic blood pressure }, Code { code: 8462-4, system: http://loinc.org, version: null, display: Diastolic blood pressure }] }` |
| `Echo Age Band` | `[21, 65]` |
| `Echo Date Window` | `[2026-01-01, 2026-12-31)` |
| `Echo Instant Window` | `[2026-01-01T00:00:00.000+00:00, 2026-12-31T23:59:59.999+00:00)` |
| `Echo Allowed Labels` | `[gamma, delta, pinned-1.0.0]` |
| `Echo Allowed Counts` | `[1, 2, 3]` |
| `Echo Settings` | `Tuple { Mode: strict, Retries: 3 }` |
| `Echo Global Only Note` | `from-global` |
| `Echo Never Overridden` | `7` |
| `Echo No Default` | `null` |
| `Threshold Doubled` | `82` |
| `Big Count Plus One` | `7000000001` |
| `Ratio Of Threshold` | `10.25` |
| `Dose Doubled` | `10 'mg'` |
| `Label In Allowed` | `false` |
| `Allowed Counts Sum` | `6` |
| `Threshold In Counts` | `false` |
| `Age At Start Date` | `56` |
| `Age In Band` | `true` |
| `Start Date In Window` | `true` |
| `Start Instant In Window` | `true` |
| `Window Days` | `364` |
| `Settings Mode Retries` | `strict:3` |
| `Primary Code In Concept` | `true` |
| `No Default Or Fallback` | `-1` |
| `Patient` | `Patient(id=5b6c1a10-3d2e-4f71-9a01-0a1b2c3d4e04)` |

## ValidationSample

Library `ValidationSample` version `1.0.0`. Thirteen test cases under
`input/tests/library/ValidationSample/`, one per test case validation check
(plus one clean baseline and one clean Bundle). The primary expected result is
the set of validation findings the language server reports; the define values
and execution outcome are secondary.

How to read this section:

- Each case folder has a minimal MeasureReport (`MeasureReport-<uuid>.json`)
  that carries the case description (`cqm-testCaseDescription`) and the
  patient id, because vscode-cql only reads a case title from a MeasureReport.
  The Patients and Bundle entries carry no description extension. The
  MeasureReport counts as one resource in every "Expected counts" line, and
  has no `group` (library cases have no populations). Its `measure` is
  `http://fhir.org/guides/cqf/cql-test-content/Measure/ValidationSample`; the
  validator does not resolve it, so that raises nothing. Its `subject` is the
  folder id, like the other resources.
- The MeasureReport is always a loose file, also in the Bundle cases (9 and
  12): the extension only reads loose files named `MeasureReport*`.
- Validation findings come from the `org.opencds.cqf.cql.ls.validateTestCase`
  command (cql-language-server 5.1.0), run on each case folder with profile
  validation `off` and the config's `sharedDirs` resolved against `input/tests`
  (what the extension sends). Only the structural checks run.
- The raw response carries `severity` as the numbers `0` (error) and `1`
  (warning), not the strings the extension's TypeScript type declares. The
  tables show them as ERROR and WARNING.
- Line is the 1-based line in the file. Message contains is a stable fragment
  of the message, which also holds ids.
- Execution values come from `cql_test_run_suite` with the config in
  `input/tests/config.jsonc`. Every case is run; none is in
  `testCasesToExclude` (see "Execution notes").
- `Finished Encounters` and `Observation Ids` are lists of one element or
  empty, so order does not matter.

Execution notes (observed with LS 5.1.0 and cql-mcp 0.1.0-rc.2):

- The malformed-JSON case (7) is the only case that fails: the run reports
  `Found empty or invalid content at path <Observation file>` as the case
  error and returns no defines. The other twelve cases still run, so a broken
  case does not stop the suite and needs no exclusion.
- The no-Patient case (5) runs. `Patient` is `null` (there is no Patient
  resource) but retrieves still return the folder's Encounter and Observation
  because they reference the folder id.
- Bundle files (cases 9 and 12) are not loaded as data. Those cases run with
  `Patient` `null` and zero Encounters and Observations, although validation
  reads the Bundle entries (case 9 validates clean). Validation and execution
  disagree about Bundles.
- Case 4 (wrong subject): the Observation is not returned by the retrieve
  (`Observation Count` 0) because its subject is another Patient.
- Case 8 (`sharedDirs`): the Encounter lives in `input/tests/shared-resources`,
  so execution does not see it (`Encounter Count` 0). Only validation uses
  `sharedDirs`.
- The MeasureReport does not change any define or the execution outcome: it
  is loaded as data but no define reads it. In case 7 it is valid JSON, so
  only the truncated Observation fails. In the Bundle cases (9, 12) the loose
  MeasureReport is read and validated while the Bundle is still not loaded.
- Case 3 (duplicate ids): the second file is read as well, but the Observation
  is counted once.

### Case 1: Good

- Folder and patient id: `37d8f0a8-5938-4718-90df-f32cbed02937`
- Check: No findings. Baseline.
- Expected counts: 4 resources, 0 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| none | none | - | - | - | - |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=15838223-4f34-4ca5-8273-292dbae9d74b)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[73acd216-8ece-4290-b0a4-8e3d1952249a]` |
| `Patient` | `Patient(id=37d8f0a8-5938-4718-90df-f32cbed02937)` |

### Case 2: Dangling reference

- Folder and patient id: `7e571a4f-4b42-4740-af21-6bf1236e75f2`
- Check: Observation.encounter points at an Encounter id that is not in the folder.
- Expected counts: 4 resources, 1 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| ERROR | `ERR_DANGLING_REFERENCE` | `Observation-4d77f7e1-258e-4f1b-a3fc-68475b70bec3.json` | `encounter.reference` | 18 | Dangling reference |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=16e363fa-1960-4294-87aa-b06840e9b311)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[4d77f7e1-258e-4f1b-a3fc-68475b70bec3]` |
| `Patient` | `Patient(id=7e571a4f-4b42-4740-af21-6bf1236e75f2)` |

### Case 3: Duplicate resource ids

- Folder and patient id: `91074f1f-454b-4446-aa29-c62ab40f2cc9`
- Check: Two Observation files with the same id.
- Expected counts: 5 resources, 2 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| ERROR | `ERR_DUPLICATE_ID` | `Observation-2679e6ef-b9bc-48ac-becb-a3fb88412b9c-copy.json` | `id` | 3 | Duplicate resource identifier |
| ERROR | `ERR_DUPLICATE_ID` | `Observation-2679e6ef-b9bc-48ac-becb-a3fb88412b9c.json` | `id` | 3 | Duplicate resource identifier |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=61b405d2-4757-481d-8506-a9d35390f044)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[2679e6ef-b9bc-48ac-becb-a3fb88412b9c]` |
| `Patient` | `Patient(id=91074f1f-454b-4446-aa29-c62ab40f2cc9)` |

### Case 4: Wrong subject

- Folder and patient id: `d3c58b79-bb46-4bf2-bb7d-67dd7cc6120a`
- Check: Observation.subject references another Patient. That Patient is not
  in the folder either, so a dangling reference is also reported.
- Expected counts: 4 resources, 2 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| ERROR | `ERR_PATIENT_MISMATCH` | `Observation-17b63c63-0ec1-4647-b4af-f36818195d69.json` | `subject.reference` | 15 | references Patient |
| ERROR | `ERR_DANGLING_REFERENCE` | `Observation-17b63c63-0ec1-4647-b4af-f36818195d69.json` | `subject.reference` | 15 | Dangling reference |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=b55a432f-7628-4a1f-b163-cc88a1c5b53b)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `0` |
| `Observation Ids` | `[]` |
| `Patient` | `Patient(id=d3c58b79-bb46-4bf2-bb7d-67dd7cc6120a)` |

### Case 5: No Patient resource

- Folder and patient id: `ac2a6500-da7f-4830-bbb2-e03019ad9f5c`
- Check: Folder with an Encounter and an Observation but no Patient. Both
  reference the folder id as the Patient, which is not present, so two
  dangling references are also reported. There is no Patient, so the
  description lives only on the MeasureReport, whose `subject` also dangles
  (a third dangling reference, expected: the Patient is absent by design).
- Expected counts: 3 resources, 4 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| ERROR | `ERR_NO_PATIENT` | `ac2a6500-da7f-4830-bbb2-e03019ad9f5c` | - | 1 | contains no Patient resource |
| ERROR | `ERR_DANGLING_REFERENCE` | `Encounter-425d728b-de3f-4b1e-bbe2-22996d1858be.json` | `subject.reference` | 11 | Dangling reference |
| ERROR | `ERR_DANGLING_REFERENCE` | `Observation-9ee3815c-30d3-4c20-8968-7c40157be3b1.json` | `subject.reference` | 15 | Dangling reference |
| ERROR | `ERR_DANGLING_REFERENCE` | `MeasureReport-ac8b21dd-5f96-41d2-b046-ae56301db135.json` | `subject.reference` | 47 | Dangling reference |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=425d728b-de3f-4b1e-bbe2-22996d1858be)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[9ee3815c-30d3-4c20-8968-7c40157be3b1]` |
| `Patient` | `null` |

### Case 6: Missing required status

- Folder and patient id: `0e8a0efd-edce-4797-b74d-c979daa7df4b`
- Check: Observation without `status`.
- Expected counts: 4 resources, 1 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| ERROR | `ERR_MISSING_REQUIRED_FIELD` | `Observation-609a3b4a-fb8b-4635-8cfd-4fc4e1eb0ee1.json` | `status` | 2 | is missing mandatory field 'status' |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=a4e91be0-967c-41b3-abbe-3063e2d325cf)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[609a3b4a-fb8b-4635-8cfd-4fc4e1eb0ee1]` |
| `Patient` | `Patient(id=0e8a0efd-edce-4797-b74d-c979daa7df4b)` |

### Case 7: Malformed JSON

- Folder and patient id: `22a2b16b-ec6e-4add-ac66-461a32a6229e`
- Check: Observation file truncated mid-object.
- Expected counts: 3 resources, 1 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| ERROR | `ERR_INVALID_JSON` | `Observation-bcc4b997-6e78-4b9d-a813-34a408912cf3.json` | - | 20 | Invalid JSON in |

Execution:

| Outcome | Expected |
| --- | --- |
| `Case status` | `failed` |
| `Error contains` | `Found empty or invalid content at path` |

### Case 8: Shared directory (sharedDirs)

- Folder and patient id: `40e525e1-fa2e-41cc-8431-b7f57b6fb9ae`
- Check: Observation.encounter resolves only through
  `validation.options.sharedDirs` (`shared-resources`).
- Expected counts: 3 resources, 0 errors, 0 warnings
- Without `sharedDirs` the same case reports one `ERR_DANGLING_REFERENCE`
  (`Encounter/<shared id>`).

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| none | none | - | - | - | - |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `0` |
| `Finished Encounters` | `[]` |
| `Has Finished Encounter` | `false` |
| `Observation Count` | `1` |
| `Observation Ids` | `[b2998e8a-8773-48a2-8af5-eef79258e71c]` |
| `Patient` | `Patient(id=40e525e1-fa2e-41cc-8431-b7f57b6fb9ae)` |

### Case 9: Bundle style

- Folder and patient id: `3e5a1425-176e-48be-88a1-1c270f624a4f`
- Check: Patient, Encounter and Observation as entries of one collection Bundle.
- Expected counts: 4 resources, 0 errors, 0 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| none | none | - | - | - | - |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `0` |
| `Finished Encounters` | `[]` |
| `Has Finished Encounter` | `false` |
| `Observation Count` | `0` |
| `Observation Ids` | `[]` |
| `Patient` | `null` |

### Case 10: Multiple patients

- Folder and patient id: `566b4784-dfd8-419a-8248-c08c87e4f35c`
- Check: Two Patient resources in one folder.
- Expected counts: 5 resources, at least 1 errors, 0 warnings
- Optional finding codes: `ERR_PATIENT_MISMATCH`. It appears when the second
  Patient is the one the validator picks; the pick, and so the file named in
  `ERR_MULTIPLE_PATIENTS`, depends on directory listing order.
- Optional finding codes: `ERR_MEASURE_REPORT_SUBJECT`. The MeasureReport
  `subject` (and contained Parameters `subject`) name the folder id. When the
  validator picks the second Patient it reports both as not matching that
  Patient (two findings, `MeasureReport-f7c4f430-ca14-410c-a5fb-5d299721d922.json`
  lines 16 and 47). Same ordering dependence as above.

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| ERROR | `ERR_MULTIPLE_PATIENTS` | any Patient file | - | any | contains multiple Patient resources |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=d67a4a38-d9b1-4ddf-ae6a-e8de1c5def5f)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[cc7ece9b-1df1-44ea-81e2-0df246ea0bf7]` |
| `Patient` | `Patient(id=566b4784-dfd8-419a-8248-c08c87e4f35c)` |

### Case 11: Encounter missing class (warning)

- Folder and patient id: `45704560-7f9b-403d-a37f-75ef73eb7eb2`
- Check: Encounter without `class`.
- Expected counts: 4 resources, 0 errors, 1 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| WARNING | `WARN_MISSING_REQUIRED_FIELD` | `Encounter-490a0905-2c9e-478a-b27b-fe71d7d8e716.json` | `class` | 2 | is missing 'class' |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `1` |
| `Finished Encounters` | `[Encounter(id=490a0905-2c9e-478a-b27b-fe71d7d8e716)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[9810f878-263a-41f0-a9d9-f6bd80b278f9]` |
| `Patient` | `Patient(id=45704560-7f9b-403d-a37f-75ef73eb7eb2)` |

### Case 12: Bundle fullUrl mismatch (warning)

- Folder and patient id: `ce2dff51-cd2e-4208-b18c-74159c1ec065`
- Check: Encounter entry fullUrl is a different urn:uuid than its id.
- Expected counts: 3 resources, 0 errors, 1 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| WARNING | `WARN_FULLURL_MISMATCH` | `Bundle-ce2dff51-cd2e-4208-b18c-74159c1ec065.json` | `entry[1].resource.fullUrl` | 30 | does not match resource |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `0` |
| `Finished Encounters` | `[]` |
| `Has Finished Encounter` | `false` |
| `Observation Count` | `0` |
| `Observation Ids` | `[]` |
| `Patient` | `null` |

### Case 13: Mixed errors and warnings

- Folder and patient id: `8e0f0951-e2bb-4450-8497-f2626a1a470d`
- Check: One Encounter without `status` and `class`, another without `class`.
  The error takes precedence over the warnings.
- Expected counts: 5 resources, 1 errors, 2 warnings

Validation findings:

| Severity | Code | File | JSON path | Line | Message contains |
| --- | --- | --- | --- | --- | --- |
| WARNING | `WARN_MISSING_REQUIRED_FIELD` | `Encounter-29dc77e8-a86b-4899-9975-6bc78b3869d7.json` | `class` | 2 | is missing 'class' |
| ERROR | `ERR_MISSING_REQUIRED_FIELD` | `Encounter-cc1c4f50-9abd-4565-9b00-3e3ecdc65141.json` | `status` | 2 | is missing mandatory field 'status' |
| WARNING | `WARN_MISSING_REQUIRED_FIELD` | `Encounter-cc1c4f50-9abd-4565-9b00-3e3ecdc65141.json` | `class` | 2 | is missing 'class' |

Execution:

| Define | Expected value |
| --- | --- |
| `Encounter Count` | `2` |
| `Finished Encounters` | `[Encounter(id=29dc77e8-a86b-4899-9975-6bc78b3869d7)]` |
| `Has Finished Encounter` | `true` |
| `Observation Count` | `1` |
| `Observation Ids` | `[cc542df1-b982-4ddf-b475-a69445acac43]` |
| `Patient` | `Patient(id=8e0f0951-e2bb-4450-8497-f2626a1a470d)` |

## RuntimeErrorSample

Library `RuntimeErrorSample` version `1.0.0`. Six library-style test cases
under `input/tests/library/RuntimeErrorSample/`, each a Patient, zero to two
Observations, and a minimal MeasureReport that carries the case description.
The library compiles cleanly (no errors, no warnings) but some defines fail
when they are evaluated. It is kept apart from the other libraries because a
runtime error discards every result of its case.

Observed with LS 5.1.0 (translator and engine 5.6.1) and cql-mcp 0.1.0-rc.2,
through `cql_test_run_suite` and `cql_execute`.

### Defines

| Define | Kind | Behavior |
| --- | --- | --- |
| `Plain Number` | succeeds | `42` |
| `Plain Text` | succeeds | `still here` |
| `Patient Gender` | succeeds | the Patient's gender |
| `Observation Count` | succeeds | number of Observations in the folder |
| `Divide By Zero` | null | `1 / 0` returns null, no error |
| `Integer Divide By Zero` | null | `1 div 0` returns null, no error |
| `Modulo By Zero` | null | `1 mod 0` returns null, no error |
| `Bad DateTime String` | null | `ToDateTime('not a date')` returns null |
| `Bad Integer String` | null | `ToInteger('abc')` returns null |
| `Bad Decimal String` | null | `ToDecimal('abc')` returns null |
| `Empty Singleton` | null | `singleton from` an empty list returns null |
| `Multi Singleton` | throws when armed | `singleton from` a two-element list |
| `Strict Cast` | throws when armed | `cast` of an Integer to String |
| `Message Error` | throws when armed | `Message(...)` with severity `'Error'` |
| `Only Observation` | throws on data | `singleton from` the Observations |

Armed means the Patient's gender selects the failing branch: `unknown` arms
`Multi Singleton`, `male` arms `Strict Cast`, `other` arms `Message Error`,
and `female` arms none. A define that is not armed returns a harmless value
(`1`, `1` and `a`). The errors are armed by data instead of being
unconditional so that most cases can still show what a success and a single
failure look like. A truly unconditional error would fail every case.
`Only Observation` throws when the folder has two or more Observations.

### Runtime error behavior (all cases)

- A define that throws wipes out every result of its case, including the
  defines that succeeded and the `Patient` row. The case has no values at all.
- `cql_test_run_suite` reports such a case as `failed`, never `errored`, with
  the engine message as its only entry in `errors` and an empty `expressions`.
- `cql_execute` reports `success: false` with one expression named `Error`
  whose value is the engine message. The same entry is in `diagnostics`.
  `logs` is empty.
- The message never names the failing define, its library or its line. The
  name `Error` is a fixed label, not a define.
- When two defines would fail, only one error is reported. Case 6 shows that
  `Message Error` is reported rather than `Only Observation`.
- A bad case does not stop the suite: every case runs.
- Batch failure summary of the full suite: `counts` is
  `total 6, passed 1, failed 5, skipped 0, errored 0`. There is no other
  summary field and no per-case title in the result.
- The suite result echoes global config parameters in `parametersApplied`
  (`Global Only Note`, `Ratio`, `Label`) although this library declares none
  of them. It is harmless here.

### Case 1: OneObservation

- Folder and patient id: `7c3e9d10-5a4b-4e62-8b01-0a1b2c3d5f01`
- Execution outcome: `passed`
- Error essence: none
- Setup: gender female (nothing armed), one Observation.

| Define | Value |
| --- | --- |
| `Plain Number` | `42` |
| `Plain Text` | `still here` |
| `Patient Gender` | `female` |
| `Observation Count` | `1` |
| `Divide By Zero` | `null` |
| `Integer Divide By Zero` | `null` |
| `Modulo By Zero` | `null` |
| `Bad DateTime String` | `null` |
| `Bad Integer String` | `null` |
| `Bad Decimal String` | `null` |
| `Empty Singleton` | `null` |
| `Multi Singleton` | `1` |
| `Strict Cast` | `a` |
| `Message Error` | `1` |
| `Only Observation` | `Observation(id=7c3e9d10-5a4b-4e62-8b01-0a1b2c3d6101)` |
| `Patient` | `Patient(id=7c3e9d10-5a4b-4e62-8b01-0a1b2c3d5f01)` |

### Case 2: TwoObservations

- Folder and patient id: `7c3e9d10-5a4b-4e62-8b01-0a1b2c3d5f02`
- Execution outcome: `failed`
- Error essence: `Expected a list with at most one element`
- Setup: gender female, two Observations. Only `Only Observation` throws.
- Defines returned: none. Even the succeeding defines are lost.

### Case 3: MessageError

- Folder and patient id: `7c3e9d10-5a4b-4e62-8b01-0a1b2c3d5f03`
- Execution outcome: `failed`
- Error essence: `CTC-ERR: Deliberate runtime error`
- Setup: gender other, one Observation. Only `Message Error` throws.
- Defines returned: none.
- The full message is the text, a newline, then the `Message` source value
  (`CTC-ERR: Deliberate runtime error\n1`). The code `CTC-ERR` is part of it.

### Case 4: MultiSingleton

- Folder and patient id: `7c3e9d10-5a4b-4e62-8b01-0a1b2c3d5f04`
- Execution outcome: `failed`
- Error essence: `Expected a list with at most one element`
- Setup: gender unknown, one Observation. Only `Multi Singleton` throws.
- Defines returned: none.
- The message is the same as in case 2, so the message alone cannot tell which
  define failed.

### Case 5: StrictCast

- Folder and patient id: `7c3e9d10-5a4b-4e62-8b01-0a1b2c3d5f05`
- Execution outcome: `failed`
- Error essence: `Cannot cast 1 to`
- Setup: gender male, one Observation. Only `Strict Cast` throws.
- Defines returned: none.
- The full message is `Cannot cast 1 to org.hl7.elm.r1.NamedTypeSpecifier@<hash>.`
  The `<hash>` changes on every run, and the type is not printed by name
  (engine message quirk). Match only the stable prefix.

### Case 6: TwoErrors

- Folder and patient id: `7c3e9d10-5a4b-4e62-8b01-0a1b2c3d5f06`
- Execution outcome: `failed`
- Error essence: `CTC-ERR: Deliberate runtime error`
- Setup: gender other, two Observations. Both `Message Error` and
  `Only Observation` would throw. Only the first is reported. Defines appear
  to be evaluated in alphabetical order (the result lists are sorted that
  way), so `Message Error` comes before `Only Observation`.
- Defines returned: none.

## CompileErrorSample

`CompileErrorSample` is a library that does not compile, on purpose. Every
flagged line in the CQL produces exactly one diagnostic (8 errors, 3
warnings). Nothing in it executes. Use it to check squiggles, the Problems
panel and the failure path of a run. It is not a template: do not fix it.

Two sources report the diagnostics, and they agree on everything except the
line base:

- The language server (`textDocument/publishDiagnostics` after
  `textDocument/didOpen`) uses 0-indexed lines and characters.
- `cql_validate` (cql-mcp) reports the same ranges with the line number
  1-indexed (one higher); the characters are identical.

Neither source emits anything for `FHIRHelpers` or for the other libraries
because of this library, and compiling the other libraries emits nothing
about it. There is no Info or hint-level diagnostic: `cql-options.json` sets
`errorLevel` to Info, but this compiler version emits none of that
severity for any construct tried. LS severity 1 is Error and 2 is Warning;
`cql_validate` calls them `error` and `warning`.

### Diagnostics

| # | Severity | LSP range (line:char-line:char) | cql_validate range | Message contains | Caused by |
| --- | --- | --- | --- | --- | --- |
| 1 | error | 13:0-13:53 | 14:0-14:53 | Could not load source for library MissingLibrary | `include MissingLibrary` (ERROR 1) |
| 2 | error | 23:24-23:36 | 24:24-24:36 | Could not resolve identifier NoSuchDefine | `NoSuchDefine` (ERROR 2) |
| 3 | error | 26:24-26:31 | 27:24-27:31 | Could not resolve call to operator Add with signature (System.Integer, System.String) | `1 + 'a'` (ERROR 3) |
| 4 | error | 29:22-29:38 | 30:22-30:38 | Could not resolve call to system operator Length.  Expected 1 arguments | `Length('a', 'b')` (ERROR 4) |
| 5 | error | 32:25-32:34 | 33:25-33:34 | Could not resolve call to operator Length with signature (System.Integer) | `Length(5)` (ERROR 5) |
| 6 | error | 35:27-35:52 | 36:27-36:52 | Could not resolve identifier Nope Codes | `"Nope Codes"` in the retrieve (ERROR 6) |
| 7 | error | 38:27-38:44 | 39:27-39:44 | Could not resolve call to operator NoSuchFunction with signature (System.Integer) | `NoSuchFunction(1)` (ERROR 7) |
| 8 | error | 41:35-41:49 | 42:35-42:49 | Member noSuchProperty not found for type Patient | `Patient.noSuchProperty` (ERROR 8) |
| 9 | warning | 44:25-44:33 | 45:25-45:33 | The quantity unit '[IU]' is a UCUM arbitrary unit | `5 '[IU]'` (WARNING 1) |
| 10 | warning | 47:23-47:49 | 48:23-48:49 | An alias identifier Valid Control is hiding another identifier of the same name | alias `"Valid Control"` in the query (WARNING 2) |
| 11 | warning | 50:26-50:41 | 51:26-51:41 | String literal 'Valid Control' matches the identifier Valid Control | `'Valid Control'` (WARNING 3) |

Counts: `cql_validate` reports `valid: false`, `errorCount: 8`,
`warningCount: 3`. The LS publishes the same 11 diagnostics, 8 with severity
1 and 3 with severity 2. The control define `Valid Control` produces nothing.

Notes on what was tried and left out:

- A reference to a member of the missing include (`Missing."Anything"`)
  adds a second error ("Could not resolve identifier Missing"), so it is not
  used. The include error stands alone.
- A retrieve with a code path the type lacks, or with no primary code path,
  gives two warnings per line, so it is not used.
- `cql-options.json` has `DisableListDemotion` and `DisableListPromotion`,
  so demotion and promotion do not warn; they are hard errors instead (for
  example `({1,2}) = 1` is "Could not resolve call to operator Equal").

### Case 1: LibraryDoesNotCompile

- Folder and patient id: `6869081c-0462-4749-87f9-df2b72bc966c`
- Check: a suite run of a library that fails to compile.

Run outcome (`cql_test_run_suite`, suite `CompileErrorSample`):

| Field | Expected |
| --- | --- |
| `counts` | total 1, passed 0, failed 1, skipped 0, errored 0 |
| Case status | `failed` |
| Case `expressions` | empty |
| Case `errors` | one string starting `Library CompileErrorSample loaded, but had errors:` followed by the 8 error messages, joined with a comma and a space, in source order |

The error string lists only the 8 errors. The 3 warnings are not part of it.
`cql_execute` on the file returns `success: false` with the same text as a
single `Error` expression. Config-global parameters (`Global Only Note`,
`Ratio`, `Label`) still appear in `parametersApplied` with source
`config-global`, although this library declares none of them.

Batch failure summary: the extension's library batch (Execute CQL on several
libraries, `library-batch.ts`) treats the failed execution as a failure,
keeps going and shows one warning toast at the end. For a batch of 3
libraries where only this one fails the text is
`CQL execution finished — 1 of 3 libraries failed: CompileErrorSample (<n>s)`
with an Open Logs button. This text comes from reading the source; it was
not observed in a running VS Code.

## FormattingSample

Library `FormattingSample` version `1.0.0`. A deliberately badly formatted
library that exercises Format Document (`textDocument/formatting`). It has one
library-style test case under `input/tests/library/FormattingSample/`, a
Patient plus a MeasureReport that carries the case description, so the
library also executes. The point of the library is the source text, not the
define values: the same defines must evaluate to the same values before and
after formatting.

### What the source gets wrong

`input/cql/FormattingSample.cql` compiles with 0 errors and 0 warnings and is
wrong on purpose:

- Indentation: a tab-indented body, bodies indented by 6 and 4 spaces, an
  `else` indented by a tab, a bare `if` at column 0, a mis-indented `case`.
- Spacing: extra spaces around operators (`>=`, `=`, `>`), around
  parentheses (`(  Value   Integer  )`, `(   21   )`, `( -5 )`), before the
  define colon (`define "X" :`) and after `define` (`define   "X"`), and
  no spaces in `Value*2`.
- Blank lines: none between the header lines, two or three in other places,
  none between the last defines.
- Long single-line queries: `Long Query` (with, such that, where, return and
  sort desc on one line) and the nested `Nested Query`.
- Mixed-case identifiers that CQL allows: the function `"doubleIT"`, the
  aliases `nUm` and `OtHeR`, the quoted define `"Mixed Case Define"`.
- Comments in awkward places: a trailing line comment, a line comment after
  an operand, a block comment glued to the end of a define, a block comment at
  the start of a function body, a line comment between `else if` and `else`, a
  block comment inside a nested query, and a line comment at the end of the
  file.
- A multi-line `if` / `else if` / `else` (`Pick Label`) and a multi-line
  `case` (`Label Case`).
- A query with `with` (such that), `where`, `return` and `sort`
  (`Long Query`), and a nested query (`Nested Query`).

Empirical limits of "badly formatted" (CQL is case-sensitive, checked with
`cql_validate` on scratch probes):

- Uppercase keywords do not compile (`LIBRARY`, `DEFINE` and so on give
  `Syntax error at LIBRARY`). The file uses lowercase keywords.
- The same alias or function written with different casing does not compile
  (`Could not resolve identifier LEAD`, `Could not resolve call to operator
  MYFN`). Each identifier is therefore mixed-case but spelled the same way
  everywhere.
- `Outer` is a keyword and cannot be an alias. A query source that is a bare
  list selector needs parentheses (`({ 1, 2, 3 }) Lead`).

### Expected formatter output

The oracle below is exactly what the LS returns today for the whole file
(`textDocument/formatting`, one whole-document edit; the options `tabSize`
and `insertSpaces` change nothing). Line endings are normalised to `\n`
before comparing, because the formatter itself emits mixed line endings (see
Known issues). Trailing whitespace on some lines is part of the oracle.
markdownlint accepts it inside the fence.

```cql
/*
@description: Clearly fictional sample library, deliberately badly
 formatted to exercise Format Document. The formatted result is in
 EXPECTED.md.
*/
library FormattingSample version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers

codesystem "LOINC": 'http://loinc.org'

parameter "Period" Interval<Date>default Interval[@2026-01-01, @2027-01-01 )

context Patient

define "Is Adult":
  AgeInYearsAt(start of "Period") >= 18   // trailing line comment


define "Mixed Case Define":
  Patient.gender = 'female'
    and "Is Adult"   // comment after operand
/* block comment between defines */



define function "doubleIT"(Value Integer) returns Integer:
    /* block comment in body */
  
  Value * 2

define function "Pick Label"(N Integer) returns String:
  if N < 0 then 'negative' 
    else if N = 0 then 'zero'
   // comment inside if
  
    else 'positive'

define "Label Case":
  case
    when 1 < 0 then 'a'
    when 2 > 1 then 'b' 
    else 'c' end

define "Long Query":
  ( { 5, 3, 9, 1, 7, 4 } ) nUm
    with ( { 3, 4, 5 } ) OtHeR
      such that nUm = OtHeR
    where nUm > 2
      and nUm < 10
    return nUm * 2
    sort desc

define "Nested Query":
  ( { 1, 2, 3 } ) Lead
    return ( ( { 10, 20 } ) inner  /* inline */
        
        return Lead + inner
    )

define "Quoted":
  "Mixed Case Define"

define "Call Mixed":
  "doubleIT"(21)

define "Label Of Minus Five":
  "Pick Label"(- 5)

// trailing file comment
```

### Case 1: UntidyAdult

- Folder and patient id: `b97f2c40-a8f0-4777-be23-6890532c935c`
- Patient: female, born 1990-06-15. The MeasureReport has no `group`, only the
  case description.

Defines are evaluated against the original file and again against the
formatted output. Both give the same values.

| Define | Expected value |
| --- | --- |
| `Patient` | `Patient(id=b97f2c40-a8f0-4777-be23-6890532c935c)` |
| `Is Adult` | `true` |
| `Mixed Case Define` | `true` |
| `Label Case` | `b` |
| `Long Query` | `[10, 8, 6]` |
| `Nested Query` | `[[11, 21], [12, 22], [13, 23]]` |
| `Quoted` | `true` |
| `Call Mixed` | `42` |
| `Label Of Minus Five` | `negative` |

### Formatter facts

- Idempotent: yes. Formatting the formatted output again returns identical
  text (raw bytes, including the mixed line endings).
- Comments preserved: yes, all 8 comments (the header block included) survive
  with their text unchanged. Their placement is poor (see Known issues).
- Semantics changed: no. The formatted text compiles with 0 errors and every
  define above has the same value as before.
- Options: `tabSize`, `insertSpaces` and empty options all give the same
  output. The formatter always indents with 2 spaces.
- File with a syntax error: the LS returns `null` (no edits) and the file is
  left as is. Checked on scratch probes only (a stray `::` after a define
  name, and a truncated `define "A": 1 +`).
- File with only a semantic error (unresolved identifier): it is still
  formatted, because the formatter needs a parse, not a successful compile.

### Known issues (formatter behaviour as of cql-ls-server 5.1.0)

The oracle records the output as it is. None of these are hidden.

- Mixed line endings: most lines end with `\r\n` even though the input uses
  `\n`, but output lines 1-4, 24, 29, 36, 70 and 71 end with a bare `\n`.
  A file formatted by the LS therefore has mixed line endings.
- Trailing whitespace is produced on output lines 31, 35, 38, 44 and 59
  (a space after `'negative'`, a space after `'b'`, and whitespace-only
  lines around comments).
- `Interval<Date> default` is joined to `Interval<Date>default`. It still
  compiles, but it is a lost space.
- `Interval[..., @2027-01-01)` becomes `Interval[..., @2027-01-01 )`: a stray
  space before the closing bracket.
- `"Pick Label"( -5 )` becomes `"Pick Label"(- 5)`: a space is inserted
  after the unary minus. Same value, but not what anyone writes.
- Comment placement: the block comment in a function body is moved onto its own
  line and followed by a whitespace-only line. The line comment between
  `else if` and `else` loses its indentation and is followed by a
  whitespace-only line. The inline block comment in `Nested Query` forces a
  whitespace-only line before `return`. The trailing line comment in `Is Adult`
  keeps its three leading spaces. The block comment between defines stays at
  column 0 directly after the previous define and is followed by blank lines.
- Blank lines are not normalised: runs of blank lines in the source are not
  collapsed, and a define's blank-line count depends on the comments around it.
- Spacing is added inside parentheses of query sources: `({ 5, 3 }) nUm`
  becomes `( { 5, 3 } ) nUm`.
- `case` output ends with `else 'c' end` on one line, and the nested query's
  inner `return` is indented 8 spaces with the closing `)` at 4.

## Layout deviation libraries

These libraries show how the extension classifies a library's test folder.
The classifier is `findTestCasesFolder` in
`vscode-cql/src/model/igLayoutDetector.ts`. It runs once per library and has no
repo-wide "project layout". Adding a folder never changes how another library
is classified. Every other library in this repo uses lowercase `measure/` or
`library/`, which the extension reports as `unknown-resource-type` (its
standard list is case-sensitive: `Library`, `Measure`, `PlanDefinition`,
`Questionnaire`, `ActivityDefinition`).

Case-insensitive filesystems (macOS, Windows): a folder that differs from an
existing one only by case cannot be added. So there is no `input/tests/Library/`
or `input/tests/Measure/` here, and the standard layout is shown with
`PlanDefinition/`. The classification in the table below is checked by
`verify.mjs` against the real `igLayoutDetector.ts`.

| Library | Test folder | Deviation kind | Explorer behaviour |
| --- | --- | --- | --- |
| `FlatLayoutSample` | `input/tests/FlatLayoutSample/` | `missing-resource-type` | Warning icon and Problems entry. Case still listed and runnable. |
| `StandardLayoutSample` | `input/tests/PlanDefinition/StandardLayoutSample/` | none | No warning. |
| `ParametersSample`, `ValidationSample`, `CMS10FHIRSampleScreening`, `CMS2FHIRSampleDebug` | `input/tests/library/` or `input/tests/measure/` | `unknown-resource-type` | Warning icon and Problems entry (unchanged by the libraries here). |

Running: `cql_test_run_suite` takes `suiteRoot` as the folder that directly
holds `<Library>/`, so the flat library uses `suiteRoot` `input/tests` and the
standard one uses `input/tests/PlanDefinition`. With a different `suiteRoot` it
finds 0 cases and does not error.

### FlatLayoutSample

- Folder: `input/tests/FlatLayoutSample/`
- Expected deviation kind: `missing-resource-type`
- Expected explorer behaviour: the library shows a deviation warning (flat
  layout, no resource type level). Its case is found and shown with its title.
- Suite root: `input/tests`

#### Case 1: FlatCase

- Folder and patient id: `3c9d7e10-6a41-4b52-8f01-1a2b3c4d5e01`

| Define | Expected value |
| --- | --- |
| `Gender` | `female` |
| `Birth Year` | `1985` |
| `Patient` | `Patient(id=3c9d7e10-6a41-4b52-8f01-1a2b3c4d5e01)` |

### StandardLayoutSample

- Folder: `input/tests/PlanDefinition/StandardLayoutSample/`
- Expected deviation kind: none
- Expected explorer behaviour: no warning icon and no Problems entry. The case
  is found and shown with its title.
- Suite root: `input/tests/PlanDefinition`

#### Case 1: StandardCase

- Folder and patient id: `3c9d7e10-6a41-4b52-8f01-1a2b3c4d5e02`

| Define | Expected value |
| --- | --- |
| `Gender` | `male` |
| `Birth Year` | `1972` |
| `Patient` | `Patient(id=3c9d7e10-6a41-4b52-8f01-1a2b3c4d5e02)` |

## PlanDefinition routing samples

Eight resources (the routing and prior authorization samples) in
`input/resources`, opened in the vscode-cql CQL FHIR
Resource Editor (open
`input/resources/plandefinition/PlanDefinition-UAT-Routing-Parent.json` with
**Open With... > CQL FHIR Resource Editor**). They have no test cases and no
defines. The viewer resolves each action's `definitionCanonical` against the
IG's `input/resources` index and draws a node by what the target is.

The conditions use made-up expression names and there is no CQL library, so
the CQL drawer reports the expressions as not found. That is expected.

### Node table

Actions under "Prior auth triage" in `PlanDefinition/UAT-Routing-Parent`:

| Action | Routes to | Expected node |
| --- | --- | --- |
| Run step therapy check | `PlanDefinition/UAT-Routing-StepTherapy\|1.0.0` | SUB-PLAN card with **Open** |
| Request clinical documentation | `ActivityDefinition/UAT-Request-Documentation\|1.0.0` | ACTIVITY dashed rectangle |
| Auto-approve | `ActivityDefinition/PAA-Approved\|1.0.0` | Approved outcome pill |
| Refer to specialist (missing target) | `PlanDefinition/UAT-Does-Not-Exist` | "!" marker, "not found in IG" |
| Medical necessity review (has children) | `PlanDefinition/UAT-Routing-StepTherapy\|1.0.0` | decision node, SUB-PLAN badge with **Open** |

Canonicals use the base `http://fhir.org/guides/cqf/cql-test-content/`. Only
`UAT-Does-Not-Exist` is absent from the IG.

### Expected viewer results

- Approved and Denied outcomes render as outcome pills.
- ActivityDefinition targets are dashed rectangles with an **ACTIVITY** badge
  and the target's title.
- Sub-plan targets are stacked cards with a **SUB-PLAN** badge. **Open** shows
  the sub-plan's graph in an editor beside the current one; opening it again
  only focuses that editor.
- The missing target shows a "!" marker and the tooltip "not found in IG".
  **Open** on it shows a warning and opens nothing.
- Clicking a node (not the Open button) selects it and opens the CQL drawer.
- Light, dark and high-contrast themes all keep borders, badges and the Open
  button readable.
- **Open** on the "Medical necessity review" decision node opens the
  StepTherapy graph beside the view, without selecting the node or opening
  the CQL drawer.
- Index caching, with the CQL output channel at Debug level (**Developer: Set
  Log Level...**) and watching for "Rebuilding definition index for ...":
  - editing the parent PlanDefinition (for example a title) re-renders
    without a rebuild log line;
  - creating an ActivityDefinition file under `input/resources/` that matches
    a missing target, or deleting one (for example
    `ActivityDefinition-UAT-Request-Documentation.json`), updates the routing
    on the next render;
  - deleting or moving a folder under `input/resources/` also updates it;
  - closing and reopening the viewer always rebuilds once.

### Prior authorization sample

`PlanDefinition/PriorAuth-Sample` is a plain decision graph (not a generated
questionnaire) about an invented "sample procedure". Open
`input/resources/plandefinition/PlanDefinition-PriorAuth-Sample.json` the same
way. Its `library` is `.../Library/PriorAuthSample`, which does not exist as a
file, but every condition expression has its define text embedded in a
`cqf-logicDefinition` extension, so the CQL drawer shows it. The two outcome
targets are `PlanDefinition/PriorAuth-Criteria-Met` (has a title) and
`PlanDefinition/PriorAuth-Criteria-Not-Met` (no title; its single action is
titled "Criteria not met"). Each has one action with no condition, no child
actions and no `definitionCanonical`, so the viewer treats it as an outcome.

#### Prior authorization node table

Top-level action "Sample procedure prior authorization". Each decision has
a leaf that ends the chain and a branch that continues it:

| Level | Decision | Ends the chain (leaf) | Continues |
| --- | --- | --- | --- |
| 1 | Qualifying diagnosis | `No Qualifying Diagnosis` to Criteria not met | `Has Qualifying Diagnosis` |
| 2 | First-line therapy tried | `No First Line Therapy` to Criteria not met | `Has First Line Therapy` |
| 3 | Supporting documentation | `No Supporting Documentation` to Criteria not met | `Has Supporting Documentation` |
| 4 | Exclusion condition A | `Has Exclusion Condition A` to Criteria not met | `No Exclusion Condition A` |
| 5 | Exclusion condition B | `Has Exclusion Condition B` to Criteria not met | `No Exclusion Condition B` |
| 6 | Exclusion condition C | `Has Exclusion Condition C` to Criteria not met; `Unknown Exclusion Status` to Criteria not met | `No Exclusion Condition C` to Criteria met |

The edge label comes from the condition expression: `Has ...` is "Has",
`No ...` is "No", and `Unknown Exclusion Status` is "Unknown".

### Expected prior authorization results

- There are eight outcome leaves: seven labelled "Criteria not met" and one
  labelled "Criteria Met" (level 6, "No Exclusion Condition C"). Each is a
  neutral **OUTCOME** pill with no **Open** button and no SUB-PLAN badge.
- The "Criteria Met" label comes from the target's `title`. The "Criteria not
  met" label comes from the single action's title, because that
  PlanDefinition has no `title`.
- The decision nodes have no badge and no "!" marker; every target resolves.
- Edges are labelled "Has", "No" and, on the level 6 decision, one "Unknown".
- Clicking a decision or leaf node opens the CQL drawer with that node's
  define text, for example `define "Has Qualifying Diagnosis":` followed by
  `exists [Condition: code in "Qualifying Diagnoses"]`. Most `No ...` defines are
  `not "Has ..."`; level 6 also rules out the unknown case. There is no "not
  found" report for any expression.
- The value sets and the library are invented; nothing here compiles or runs.
- The legend shows the **OUTCOME** pill, **Decision** and the **Has / No /
  Unknown** edge labels. This graph has no sub-plan, activity or "!" nodes.

## Questionnaire viewer samples

Graph PlanDefinitions, a questionnaire-style PlanDefinition, Questionnaires,
local value sets and edge cases in `input/resources` and
`input/vocabulary/valueset`, for the vscode-cql CQL FHIR Resource Editor. They
have no test cases and no defines.

To open a file, right-click it in the Explorer, choose **Open With...** and
then **CQL FHIR Resource Editor**. The editor is never the default, so the text
editor stays available. It is offered for file names or folders matching
`*PlanDefinition*.json`, `*/plandefinition/*.json`, `*Questionnaire*.json` and
`*/questionnaire/*.json`. Warnings (value sets, invalid JSON) go to the CQL
extension output channel ("Log" below), not the UI.

The viewer reads only the file itself plus, in an IG, the definitions under
`input/resources` and the value sets under `input/vocabulary/valueset`.
`cqf-logicDefinition` extensions supply the CQL drawer text and the contained
Library's `relatedArtifact` maps library names to canonicals. The libraries
the PlanDefinitions name (`AnticoagulationPathway`, `PreOpScreening`,
`StatinEca`) are not in this repo, and nothing here compiles or runs.
`answerValueSet` URLs are resolved to
`input/vocabulary/valueset/valueset-<last URL segment>.json`, found by walking
up from the opened file to the nearest `ig.ini`.

### PlanDefinition graph samples

Paths are in `input/resources/plandefinition/`.

| File | What to check | Expected result |
| --- | --- | --- |
| `PlanDefinition-Statin-ECA.json` | Open and inspect the graph | "PlanDefinition Graph" toolbar; 3 nodes and 2 edges: decision "Adult With Diabetes" with two terminal children. Edges are labelled "Has" and "No" (from the condition expression prefix). "Recommend Statin Therapy" is an Approved outcome pill and "No Statin Recommendation" is a Denied pill |
| `PlanDefinition-Statin-ECA.json` | Click a node, open the CQL drawer | The action list scrolls to the node; the drawer shows the `cqf-logicDefinition` statements for "Has Statin Indication", "No Statin Indication" and "Has Diabetes" |
| `PlanDefinition-Anticoagulation-Pathway.json` | Depth and edges | Four nesting levels (root, AF present, high stroke risk, no active bleeding). Edges are labelled "Has", "No" or "Unknown" where the condition expression starts with that word; the unconditional "Refer To Cardiology" edge has no label |
| `PlanDefinition-Anticoagulation-Pathway.json` | Outcome targets | "No Atrial Fibrillation" and "Active Bleeding" are Denied pills; "Low Stroke Risk" is a Pending pill. `PAA-Approved`, `PAA-Denied` and `PAA-Pending` map to Approved, Denied and Pending by the `PAA-` suffix of the canonical |
| `PlanDefinition-Anticoagulation-Pathway.json` | ActivityDefinition targets | "Standard Dose Apixaban", "Reduced Dose Apixaban", "Obtain Renal Function" and "Refer To Cardiology" are dashed ACTIVITY nodes showing the target's title (for example "Start apixaban"). Selecting one shows an Activity details card (kind, codes, and so on, from the ActivityDefinition). `selectionBehavior` and `relatedAction` are not shown |
| `PlanDefinition-Anticoagulation-Pathway.json` | Layout persistence | Drag nodes, toggle TB/LR, close and reopen: the saved positions are restored (workspaceState) |
| `PlanDefinition-Pre-Op-Screening.json` | Questionnaire-style PlanDefinition | Opens as the graph with a **Graph / Questionnaire** toggle in the toolbar. **Questionnaire** shows "Questionnaire Preview" with four yes/no questions, all required: the three question texts plus the fallback "Question 4". Help text is shown for items with `cpg-input-description`. **Graph** switches back. Plain PlanDefinitions show no toggle |
| `PlanDefinition-Generate-Flag-Nested.json` | Generate flag set, nested action | Falls back to the graph view (a generated questionnaire requires no nested actions) |
| `PlanDefinition-Leaf-No-Canonical.json` | Leaves with no canonical or title | Graph with a decision "Parent" and two terminal nodes with no outcome; the untitled leaf is titled "Untitled Action" |
| `PlanDefinition-Empty-Actions.json` | No actions | Graph view with 0 nodes and 0 edges; no error page |
| `PlanDefinition-Not-A-PlanDefinition.json` | File name matches, `resourceType` is Patient | Red error page "Not a supported FHIR resource" with "Close this tab to return to the default text editor." |
| `PlanDefinition-Malformed.json` | Truncated JSON | Red error page "Invalid JSON" |

### Questionnaire samples

Paths are in `input/resources/questionnaire/` unless noted.

| File | What to check | Expected result |
| --- | --- | --- |
| `Questionnaire-All-Item-Types.json` | Item rendering | The preview renders display, nested groups (repeating group "Medical history"), string, text, boolean, integer, decimal, date, multi-select choice with `answerOption`, choices from value sets, and required markers. The widgets are the choice of `@aehrc/smart-forms-renderer` |
| `Questionnaire-All-Item-Types.json` | `enableWhen` | "Packs per day" appears only after "Smoking status" is Current smoker; "Describe allergies" only after allergies is Yes; the minor warning only when age is under 18; the last item only when consent is true and age is 65 or more |
| `Questionnaire-All-Item-Types.json` | Local value sets | "Smoking status" lists Current smoker, Former smoker and Never smoker (built from `compose`); "Pain level" lists No pain, Moderate and Worst possible (from `expansion`); contained `#contained-yn` lists Yes and No. The Log has no warnings for this file |
| `Questionnaire-All-Item-Types.json` | Live edit | Edit the title in the text editor, side by side: the preview refreshes after about 200 ms. Invalid intermediate JSON is ignored silently (Log at debug level only) |
| `Questionnaire-All-Item-Types.json` | Save Response | Writes `input/tests/questionnaire-responses/QuestionnaireResponse-All-Item-Types.json` (the `Questionnaire-` prefix is swapped; the folder is created on first save) and shows a "Saved" notification with **Open** and **Reveal in Explorer** buttons. Saving again shows a modal "... already exists. Overwrite it?" with an **Overwrite** button; choosing it writes the file and says "Updated", dismissing it writes nothing. The CQL Explorer is unchanged. The folder is gitignored; delete the file afterwards |
| `zz-no-prefix-DESTRUCTIVE.json` | Save Response on a file not named `Questionnaire-*` | Writes `input/tests/questionnaire-responses/QuestionnaireResponse-zz-no-prefix-DESTRUCTIVE.json`. The source file is unchanged (regression check for an overwrite bug). If the target file already exists, a modal "Overwrite it?" confirmation appears first; dismissing it leaves the file untouched. Delete the response afterwards |
| `Questionnaire-Missing-ValueSets.json` | Value set not found locally | Each missing item shows a single placeholder option `[Terminology not loaded] <url>`; the "present" item lists real options. The Log has `ValueSet not found locally` with `Add: input/vocabulary/valueset/valueset-<id>.json` for `does-not-exist` and for the OID (the id is the OID digits) |
| `Questionnaire-Missing-ValueSets.json` | System-only compose | `valueset-system-only.json` gives a placeholder option. The Log has the warning `ValueSet has no inline concepts or expansion` and then `ValueSet not found locally` (two warnings for one file) |
| `Questionnaire-No-Items.json` | No items | The preview opens with an empty form; no error page |
| `Questionnaire-Wrong-Type.json` | Observation in the questionnaire folder | Error page "Not a supported FHIR resource" |
| `QuestionnaireResponse-All-Item-Types.json` | A QuestionnaireResponse in the questionnaire folder | A sample response for `All-Item-Types`. The folder matches the editor, so it is offered under Open With and shows the error page "QuestionnaireResponses cannot be viewed here. Open the Questionnaire instead." |
| `input/resources/misc/my-Questionnaire-by-name-only.json` | File name pattern outside the folders | The editor is offered under Open With; it renders one string question |
| `*.cql`, `input/vocabulary/valueset/*.json` | Editor not offered for non-matching files | Open With does not list "CQL FHIR Resource Editor" |
| any matched file, in the text editor | Read-only | The viewer never edits the source; the only write path is Save Response |
