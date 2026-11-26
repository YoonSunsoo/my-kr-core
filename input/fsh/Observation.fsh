Alias: $KRCoreBodyWeight = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-bodyweight
Alias: $observation-category = http://terminology.hl7.org/CodeSystem/observation-category
Alias: $loinc = http://loinc.org

Instance: observation-bodyweight-20261116
InstanceOf: MyKRCoreBodyWeight
Usage: #example
Title: "体重：52.3 kg（2026-11-16）"
Description: "回送当日朝の体重"

* status = #final
* category[VitalSigns] = $observation-category#vital-signs "Vital Signs"
* code.coding[Loinc] = $loinc#29463-7 "Body weight"
* subject = Reference(patient-kim-sunja)
* encounter = Reference(encounter-admission-svuh)
* effectiveDateTime = "2026-11-16T07:00:00+09:00"
* valueQuantity = 52.3 $ucum#kg "kg"
