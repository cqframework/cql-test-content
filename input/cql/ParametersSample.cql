/*
@description: Clearly fictional sample library that exercises parameter
 handling. One parameter of every practical CQL type, each with a CQL default,
 plus one with no default and one that no config tier ever overrides. Each
 parameter is echoed by a define, followed by a few derived defines. Which
 tier of input/tests/config.jsonc wins is shown per test case in EXPECTED.md.
*/
library ParametersSample version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.1.0' called FHIRHelpers

codesystem "LOINC": 'http://loinc.org'

// Scalars
parameter "Enabled" Boolean default true
parameter "Threshold" Integer default 10
parameter "Big Count" Long default 5000000000L
parameter "Ratio" Decimal default 0.5
parameter "Label" String default 'cql-default'

// Temporal. DateTime defaults carry an explicit Z so results do not depend on
// the time zone of the machine that runs them.
parameter "Start Date" Date default @2026-03-01
parameter "Start Instant" DateTime default @2026-03-01T08:30:00.000Z
parameter "Opening Time" Time default @T09:00:00.000

// Clinical types
parameter "Dose" System.Quantity default 5 'mg'
parameter "Primary Code" Code default Code '8480-6' from "LOINC" display 'Systolic blood pressure'
parameter "Primary Concept" Concept default Concept {
  Code '8480-6' from "LOINC" display 'Systolic blood pressure',
  Code '8462-4' from "LOINC" display 'Diastolic blood pressure'
} display 'Blood pressure'

// Intervals
parameter "Age Band" Interval<Integer> default Interval[18, 75]
parameter "Date Window" Interval<Date> default Interval[@2026-01-01, @2027-01-01)
parameter "Instant Window" Interval<DateTime>
  default Interval[@2026-01-01T00:00:00.000Z, @2027-01-01T00:00:00.000Z)

// Lists and Tuple
parameter "Allowed Labels" List<String> default { 'alpha', 'beta' }
parameter "Allowed Counts" List<Integer> default { 1, 2, 3 }
parameter "Settings" Tuple { Mode String, Retries Integer } default Tuple { Mode: 'strict', Retries: 3 }

// Special cases
// Declared in the config at the global tier only.
parameter "Global Only Note" String default 'cql-default-note'
// No config tier ever overrides this one, so its source is "default".
parameter "Never Overridden" Integer default 7
// No default. Null unless a config tier supplies a value (none does).
parameter "No Default" Integer

context Patient

define "Echo Enabled": "Enabled"
define "Echo Threshold": "Threshold"
define "Echo Big Count": "Big Count"
define "Echo Ratio": "Ratio"
define "Echo Label": "Label"
define "Echo Start Date": "Start Date"
define "Echo Start Instant": "Start Instant"
define "Echo Opening Time": "Opening Time"
define "Echo Dose": "Dose"
define "Echo Primary Code": "Primary Code"
define "Echo Primary Concept": "Primary Concept"
define "Echo Age Band": "Age Band"
define "Echo Date Window": "Date Window"
define "Echo Instant Window": "Instant Window"
define "Echo Allowed Labels": "Allowed Labels"
define "Echo Allowed Counts": "Allowed Counts"
define "Echo Settings": "Settings"
define "Echo Global Only Note": "Global Only Note"
define "Echo Never Overridden": "Never Overridden"
define "Echo No Default": "No Default"

define "Threshold Doubled": "Threshold" * 2
define "Big Count Plus One": "Big Count" + 1L
define "Ratio Of Threshold": "Threshold" * "Ratio"
define "Dose Doubled": "Dose" * 2
define "Label In Allowed": "Label" in "Allowed Labels"
define "Allowed Counts Sum": Sum("Allowed Counts")
define "Threshold In Counts": "Threshold" in "Allowed Counts"
define "Age At Start Date": AgeInYearsAt("Start Date")
define "Age In Band": AgeInYearsAt("Start Date") in "Age Band"
define "Start Date In Window": "Start Date" in "Date Window"
define "Start Instant In Window": "Start Instant" in "Instant Window"
define "Window Days": days between start of "Date Window" and end of "Date Window"
define "Settings Mode Retries": "Settings".Mode + ':' + ToString("Settings".Retries)
define "Primary Code In Concept": exists ("Primary Concept".codes C where C ~ "Primary Code")
define "No Default Or Fallback": Coalesce("No Default", -1)
