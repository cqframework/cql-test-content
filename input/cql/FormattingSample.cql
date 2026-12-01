/*
@description: Clearly fictional sample library, deliberately badly
 formatted to exercise Format Document. The formatted result is in
 EXPECTED.md.
*/
library FormattingSample version '1.0.0'
using FHIR version '4.0.1'
include FHIRHelpers version '4.1.0' called FHIRHelpers


codesystem "LOINC": 'http://loinc.org'



parameter "Period" Interval<Date> default Interval[@2026-01-01, @2027-01-01)

context Patient
define "Is Adult":
	AgeInYearsAt(start of "Period")   >=   18   // trailing line comment

define   "Mixed Case Define" :
      Patient.gender   =   'female'
       and    "Is Adult"   // comment after operand
/* block comment between defines */


define function "doubleIT"(  Value   Integer  ) returns Integer:
    /* block comment in body */ Value*2

define function   "Pick Label"( N Integer ) returns String:
if N < 0 then   'negative'
	else if N = 0 then 'zero'
   // comment inside if
   else 'positive'

define "Label Case":
  case
  when 1 < 0 then 'a'
      when   2 > 1   then   'b'
    else 'c'
         end

define "Long Query": ({ 5, 3, 9, 1, 7, 4 }) nUm with ({ 3, 4, 5 }) OtHeR such that nUm = OtHeR where nUm   >   2 and nUm < 10 return nUm * 2 sort   desc

define "Nested Query":
({ 1, 2, 3 }) Lead
  return  (  ({ 10, 20 }) inner  /* inline */ return  Lead + inner  )
define "Quoted":    "Mixed Case Define"
define "Call Mixed":
	"doubleIT"(   21   )

define   "Label Of Minus Five" :   "Pick Label"( -5 )

// trailing file comment
