Alias: $KRCoreKCD8VS = http://www.hl7korea.or.kr/fhir/krcore/ValueSet/krcore-kcd8-codes

Profile: PastHistoryCondition
Parent: Condition
Id: past-history-condition
Title: "Past History Condition"
Description: "既往歴。基本のFHIR R4 Conditionを親とし、KCD-8コードと problem-list-item カテゴリーを必須とする"

// 상태
* clinicalStatus 1..1 MS
* verificationStatus 1..1 MS

// 과거력 = 문제 목록
* category 1..1 MS
* category = $condition-category#problem-list-item

// KCD-8 슬라이스를 직접 만들기 (KR Core가 해 주던 일)
* code 1..1 MS
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding contains KCD-8 1..1 MS
* code.coding[KCD-8].system = "http://www.hl7korea.or.kr/CodeSystem/kostat-kcd-8" (exactly)
* code.coding[KCD-8].code 1..1 MS
* code.coding[KCD-8] from $KRCoreKCD8VS (required)
* code.text 1..1 MS

// 대상 환자
* subject MS
* subject only Reference(SVUHPatient)