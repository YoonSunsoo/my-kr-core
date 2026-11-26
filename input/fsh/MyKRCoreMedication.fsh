Profile: MyKRCoreMedication
Parent: $KRCoreMedication
Id: my-kr-core-medication
Title: "My KR Core Medication"
Description: "医薬品。KR Core Medicationを親とし、成分のATCコードと英語名を必須とする"

* code.text 1..1 MS
* ingredient.item[x] only CodeableConcept
* ingredient.itemCodeableConcept.coding[ATC] 1..1 MS