Profile: MyKRCoreAllergyIntolerance
Parent: $KRCoreAllergyIntolerance
Id: my-kr-core-allergy-intolerance
Title: "My KR Core AllergyIntolerance"
Description: "アレルギー・不耐性。KR Core AllergyIntoleranceを親とし、状態・種類・ATCコード・症状を必須とする"

* clinicalStatus 1..1 MS
* verificationStatus 1..1 MS
* type 1..1 MS
* category 1..* MS
* code.coding[ATC] 1..1 MS
* code.text 1..1 MS
* patient only Reference(SVUHPatient)
* reaction 1..* MS
* reaction.manifestation.text 1..1 MS
