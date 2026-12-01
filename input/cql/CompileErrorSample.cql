/*
@description: Clearly fictional sample library that does NOT compile, on
 purpose. Every flagged line below produces exactly one diagnostic (errors
 and warnings); EXPECTED.md lists them with their ranges. Used to exercise
 squiggles, the Problems panel and the batch failure summary. Do not "fix" it.
*/
library CompileErrorSample version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers

// ERROR 1: unresolved include (no library named MissingLibrary exists)
include MissingLibrary version '1.0.0' called Missing

valueset "Sample Codes": 'http://fhir.org/guides/cqf/cql-test-content/ValueSet/sample-codes'

context Patient

// Valid control define: compiles cleanly.
define "Valid Control": 1 + 1

// ERROR 2: undefined identifier
define "Undefined Ref": NoSuchDefine

// ERROR 3: type mismatch
define "Type Mismatch": 1 + 'a'

// ERROR 4: wrong arity (Length takes one argument)
define "Wrong Arity": Length('a', 'b')

// ERROR 5: wrong argument type (Length of an Integer)
define "Wrong Arg Type": Length(5)

// ERROR 6: reference to a valueset that is not declared
define "Missing ValueSet": [Condition: "Nope Codes"]

// ERROR 7: call to a function that does not exist
define "Unknown Function": NoSuchFunction(1)

// ERROR 8: property that the type does not have
define "Unknown Property": Patient.noSuchProperty

// WARNING 1: UCUM arbitrary unit
define "Arbitrary Unit": 5 '[IU]'

// WARNING 2: query alias hides the define "Valid Control"
define "Hiding Alias": ({ 1, 2 }) "Valid Control" return "Valid Control"

// WARNING 3: string literal that matches an identifier name
define "Literal Matches": 'Valid Control'
