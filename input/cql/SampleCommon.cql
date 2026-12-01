/*
@description: Small shared helpers for the cql-test-content sample libraries.
 Deliberately has no test cases (exercises the "hide libraries with no test
 cases" filter). Contains an overloaded function, a fluent function and an
 Interval/date helper.
@allowFluent: true
*/
library SampleCommon version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers

/*
@description: True when value is within [low, high], inclusive.
*/
define function "IsInRange"(value Integer, low Integer, high Integer):
  value >= low and value <= high

/*
@description: Formats a Quantity as '<value> <unit>'. Overloaded with the Code
 version below.
*/
define function "FormatReading"(reading System.Quantity):
  ToString(reading.value) + ' ' + reading.unit

/*
@description: Formats a Code as '<system> <code> (<display>)'. Overload of
 FormatReading.
*/
define function "FormatReading"(reading System.Code):
  reading.system + ' ' + reading.code + ' (' + reading.display + ')'

/*
@description: Fluent function. The start of an Observation's effective[x], as a
 DateTime. Null when the Observation has no effective value.
*/
define fluent function "EffectiveStart"(obs FHIR.Observation):
  if obs.effective is FHIR.dateTime then
    FHIRHelpers.ToDateTime(obs.effective as FHIR.dateTime)
  else if obs.effective is FHIR.Period then
    start of FHIRHelpers.ToInterval(obs.effective as FHIR.Period)
  else
    null as DateTime

/*
@description: Interval/date helper. Whole minutes spanned by a DateTime
 Interval; null when either boundary is unknown.
*/
define function "DurationInMinutes"(period Interval<DateTime>):
  minutes between start of period and end of period
