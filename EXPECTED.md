# Expected results

Expected value of every define, for every test case, in this repo. Run a
library with the VS Code CQL extension or the cql-mcp tools and compare the
results with the tables here.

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
