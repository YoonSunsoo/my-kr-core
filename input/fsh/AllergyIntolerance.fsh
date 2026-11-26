Alias: $KRCoreAllergyIntolerance = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-allergyintolerance
Alias: $allergy-clinical = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical
Alias: $allergy-verification = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification

Instance: allergy-penicillins
InstanceOf: MyKRCoreAllergyIntolerance
Usage: #example
Title: "アレルギー：ペニシリン系抗菌薬"
Description: "ペニシリン系抗菌薬による発疹"

* clinicalStatus = $allergy-clinical#active "Active"
* verificationStatus = $allergy-verification#confirmed "Confirmed"
* type = #allergy
* category = #medication
* code.coding[ATC] = $atc#J01C "BETA-LACTAM ANTIBACTERIALS, PENICILLINS"
* code.text = "Penicillins"
* patient = Reference(patient-kim-sunja)
* reaction.manifestation.text = "Rash"