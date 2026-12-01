/*
@description: Fixture library for test case validation. A few simple defines
 over Patient, Encounter and Observation. Each test case under
 input/tests/library/ValidationSample is built to trigger exactly one
 validation check (or none); see EXPECTED.md.
*/
library ValidationSample version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers

context Patient

/*
@description: Number of Observations the patient has, whatever their status.
*/
define "Observation Count":
  Count([Observation])

/*
@description: Number of Encounters the patient has.
*/
define "Encounter Count":
  Count([Encounter])

/*
@description: Encounters with status finished.
*/
define "Finished Encounters":
  [Encounter] E
    where E.status = 'finished'

/*
@description: True when the patient has a finished Encounter.
*/
define "Has Finished Encounter":
  exists "Finished Encounters"

/*
@description: Ids of the patient's Observations.
*/
define "Observation Ids":
  [Observation] O
    return O.id.value
