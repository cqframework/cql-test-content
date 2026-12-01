/*
@description: Clearly fictional sample proportion measure. Adults 18-75 with a
 finished office visit in the Measurement Period whose latest systolic
 screening reading in the period is elevated (>= 140 mm[Hg]). Patients with an
 advanced illness condition are excluded from the denominator.
@allowFluent: true
*/
library CMS10FHIRSampleScreening version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers
include SampleCommon version '1.0.0' called SampleCommon

codesystem "SNOMEDCT": 'http://snomed.info/sct'
codesystem "LOINC": 'http://loinc.org'
codesystem "ICD10CM": 'http://hl7.org/fhir/sid/icd-10-cm'

valueset "Office Visit": 'http://fhir.org/guides/cqf/cql-test-content/ValueSet/office-visit'
valueset "Blood Pressure Screening": 'http://fhir.org/guides/cqf/cql-test-content/ValueSet/blood-pressure-screening'
valueset "Advanced Illness": 'http://fhir.org/guides/cqf/cql-test-content/ValueSet/advanced-illness'

code "Systolic Blood Pressure": '8480-6' from "LOINC" display 'Systolic blood pressure'

parameter "Measurement Period" Interval<DateTime>
  default Interval[@2026-01-01T00:00:00.0, @2027-01-01T00:00:00.0)

context Patient

define "Age At Period Start":
  AgeInYearsAt(start of "Measurement Period")

define "Age In Range":
  SampleCommon."IsInRange"("Age At Period Start", 18, 75)

define "Elevated Threshold":
  140 'mm[Hg]'

define "Qualifying Encounters":
  [Encounter: "Office Visit"] E
    where E.status.value = 'finished'
      and FHIRHelpers.ToInterval(E.period) during "Measurement Period"

define "Qualifying Encounter Ids":
  "Qualifying Encounters" E
    return E.id.value

define "Total Encounter Minutes":
  Sum("Qualifying Encounters" E
    return SampleCommon."DurationInMinutes"(FHIRHelpers.ToInterval(E.period)))

define "Screening Observations":
  [Observation: "Blood Pressure Screening"] O
    where O.status.value in { 'final', 'amended' }
      and O.EffectiveStart() during "Measurement Period"

define "Screened Encounters":
  "Qualifying Encounters" E
    with "Screening Observations" O
      such that O.EffectiveStart() during FHIRHelpers.ToInterval(E.period)

define "Unscreened Encounters":
  "Qualifying Encounters" E
    without "Screening Observations" O
      such that O.EffectiveStart() during FHIRHelpers.ToInterval(E.period)

define "Screening Readings":
  "Screening Observations" O
    let Reading: FHIRHelpers.ToQuantity(O.value as FHIR.Quantity),
      Taken: O.EffectiveStart()
    return Tuple {
      ObservationId: O.id.value,
      Taken: Taken,
      Systolic: Reading
    }
    sort by Taken

define "Latest Reading":
  Last("Screening Readings")

define "Latest Reading Category":
  case
    when "Latest Reading" is null then 'No reading'
    when "Latest Reading".Systolic >= 160 'mm[Hg]' then 'High'
    when "Latest Reading".Systolic >= "Elevated Threshold" then 'Elevated'
    else 'Normal'
  end

define "Latest Reading Label":
  if "Latest Reading" is null then 'none'
  else SampleCommon."FormatReading"("Latest Reading".Systolic)

define "Screening Code Label":
  SampleCommon."FormatReading"("Systolic Blood Pressure")

define "Exclusion Conditions":
  [Condition: "Advanced Illness"] C
    let Onset: FHIRHelpers.ToDateTime(C.onset as FHIR.dateTime),
      Abatement: FHIRHelpers.ToDateTime(C.abatement as FHIR.dateTime)
    where Onset is not null
      and Interval[Onset, Coalesce(Abatement, end of "Measurement Period")]
        overlaps "Measurement Period"

define "Initial Population":
  "Age In Range"
    and exists "Qualifying Encounters"

define "Denominator":
  "Initial Population"

define "Denominator Exclusions":
  "Denominator"
    and exists "Exclusion Conditions"

define "Numerator":
  "Denominator"
    and "Latest Reading" is not null
    and "Latest Reading".Systolic >= "Elevated Threshold"
