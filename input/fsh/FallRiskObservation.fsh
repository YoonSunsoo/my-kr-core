Profile: FallRiskObservation
Parent: Observation
Id: fall-risk-observation
Title: "Fall Risk Observation (Morse Fall Scale)"
Description: "転倒リスク評価（Morse Fall Scale合計点）。基本のFHIR R4 Observationを親とする"

// 평가 척도 = survey
* category 1..1 MS
* category = $observation-category#survey

// 무엇을 쟀는지: Morse Fall Scale 합계 점수로 고정
* code = $loinc#59460-6

// 누구의, 어느 입원 중인지
* subject 1..1 MS
* subject only Reference(SVUHPatient)
* encounter 1..1 MS
* encounter only Reference(TransferEncounter)

// 언제
* effective[x] 1..1 MS
* effective[x] only dateTime

// 결과: 점수(숫자)
* value[x] 1..1 MS
* value[x] only Quantity

// 판정: 고위험 등
* interpretation 1..* MS
* interpretation.text 1..1 MS
