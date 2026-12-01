/*
@description: Clearly fictional sample library that compiles cleanly but has
 defines that fail when they are evaluated, so runtime-error reporting can be
 tested. Defines are grouped as: succeeding defines, defines that look risky
 but return null, errors armed by the patient gender, and one data-dependent error. Which
 ones throw, and what the tools report, is in EXPECTED.md.
*/
library RuntimeErrorSample version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers

context Patient

// Ordinary defines that always succeed.
define "Plain Number": 42
define "Plain Text": 'still here'
define "Patient Gender": Patient.gender.value
define "Observation Count": Count([Observation])

// Risky-looking defines that return null instead of throwing.
define "Divide By Zero": 1 / 0
define "Integer Divide By Zero": 1 div 0
define "Modulo By Zero": 1 mod 0
define "Bad DateTime String": ToDateTime('not a date')
define "Bad Integer String": ToInteger('abc')
define "Bad Decimal String": ToDecimal('abc')
define "Empty Singleton": singleton from ({} as List<Integer>)

// Runtime errors that throw only when armed by the Patient's administrative
// gender, so each test case can arm none, one or several of them.
// "other" arms Message Error, "unknown" arms Multi Singleton, "male" arms
// Strict Cast. "female" arms none.
define "Multi Singleton":
  singleton from (if Patient.gender.value = 'unknown' then { 1, 2 } else { 1 })
define "Strict Cast":
  cast (if Patient.gender.value = 'male' then (1 as Choice<Integer, String>)
    else ('a' as Choice<Integer, String>)) as String
define "Message Error":
  Message(1, Patient.gender.value = 'other', 'CTC-ERR', 'Error', 'Deliberate runtime error')

// Data-dependent runtime error: throws when the case has 2 or more Observations.
// (Parentheses are required: `singleton from [Observation]` is a syntax error.)
define "Only Observation": singleton from ([Observation])
