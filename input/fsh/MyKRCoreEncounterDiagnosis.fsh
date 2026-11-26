Profile: MyKRCoreEncounterDiagnosis
Parent: $KRCoreEncounterDiagnosis
Id: my-kr-core-encounter-diagnosis
Title: "My KR Core Encounter Diagnosis"
Description: "入院中の診断。KR Core Condition Profile for Encounter Diagnosisを親とし、確認状態・入院の参照などを必須とする"

* verificationStatus 1..1 MS
* code.text 1..1 MS
* subject only Reference(SVUHPatient)
* encounter 1..1 MS
* encounter only Reference(TransferEncounter)