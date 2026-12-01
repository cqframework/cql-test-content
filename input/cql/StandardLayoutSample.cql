/*
@description: Clearly fictional sample library that exists only to exercise a
 test-folder layout. See the "Layout deviation libraries" section of
 EXPECTED.md for where its test case lives and what the explorer reports.
*/
library StandardLayoutSample version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers

context Patient

define "Gender":
  Patient.gender.value

define "Birth Year":
  year from Patient.birthDate
