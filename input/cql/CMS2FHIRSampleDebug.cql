/*
@description: Clearly fictional proportion measure built to exercise the CQL
 debugger. Adults 18-75 with a finished office visit in the Measurement Period.
 The numerator needs a long visit (30 minutes or more) with an elevated
 systolic reading (>= 140 mm[Hg]) taken during it. It has multi-line defines
 (line breakpoints on inner lines), local functions that call other functions,
 calls into SampleCommon, and a deep query with nested queries, two `with`
 relationships, `let`, `where`, `return` and `sort`.
@allowFluent: true
*/
library CMS2FHIRSampleDebug version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers
include SampleCommon version '1.0.0' called SampleCommon

codesystem "LOINC": 'http://loinc.org'

valueset "Office Visit": 'http://fhir.org/guides/cqf/cql-test-content/ValueSet/office-visit'
valueset "Blood Pressure Screening": 'http://fhir.org/guides/cqf/cql-test-content/ValueSet/blood-pressure-screening'

parameter "Measurement Period" Interval<DateTime>
  default Interval[@2026-01-01T00:00:00.0, @2027-01-01T00:00:00.0)

context Patient

define function "EncounterMinutes"(E FHIR.Encounter):
  SampleCommon."DurationInMinutes"(
    FHIRHelpers.ToInterval(E.period)
  )

define function "IsLongVisit"(E FHIR.Encounter):
  "EncounterMinutes"(E) >= 30

define function "SystolicOf"(O FHIR.Observation):
  FHIRHelpers.ToQuantity(O.value as FHIR.Quantity)

define function "IsElevated"(O FHIR.Observation):
  "SystolicOf"(O) >= 140 'mm[Hg]'

define "Age At Period Start":
  AgeInYearsAt(
    start of "Measurement Period"
  )

define "Age In Range":
  SampleCommon."IsInRange"(
    "Age At Period Start",
    18,
    75
  )

define "Qualifying Encounters":
  [Encounter: "Office Visit"] E
    where E.status.value = 'finished'
      and FHIRHelpers.ToInterval(E.period)
        during "Measurement Period"

define "Long Visits":
  "Qualifying Encounters" E
    where "IsLongVisit"(E)

define "Visit Labels":
  "Qualifying Encounters" E
    return E.id.value
      + ': '
      + ToString("EncounterMinutes"(E))
      + ' min'

define "Elevated Visit Summaries":
  "Qualifying Encounters" E
    let Minutes: "EncounterMinutes"(E),
      Peak: Max(
        [Observation: "Blood Pressure Screening"] P
          where P.EffectiveStart()
            during FHIRHelpers.ToInterval(E.period)
          return "SystolicOf"(P).value
      )
    with ([Observation: "Blood Pressure Screening"] O
        where O.status.value in { 'final', 'amended' }
          and "IsElevated"(O)) Hi
      such that Hi.EffectiveStart()
        during FHIRHelpers.ToInterval(E.period)
    with "Long Visits" L
      such that L.id.value = E.id.value
    where Minutes > 0
    return Tuple {
      EncounterId: E.id.value,
      Minutes: Minutes,
      Peak: Peak
    }
    sort by Minutes desc

define "Peak Label":
  if not exists "Elevated Visit Summaries" then 'none'
  else SampleCommon."FormatReading"(
    First("Elevated Visit Summaries").Peak
      * 1 'mm[Hg]'
  )

define "Initial Population":
  "Age In Range"
    and exists "Qualifying Encounters"

define "Denominator":
  "Initial Population"

define "Numerator":
  "Denominator"
    and exists "Elevated Visit Summaries"
