Profile: DischargeMedicationRequest
Parent: $KRCoreMedicationRequest
Id: discharge-medication-request
Title: "Discharge Medication Request"
Description: "退院処方。KR Core MedicationRequestを親とし、カテゴリーを退院（discharge）に固定する"

// 퇴원약 전용: category 고정
* category 1..1 MS
* category = $mr-category#discharge

// 참조 대상을 우리 Profile로 좁히기
* medication[x] only Reference(MyKRCoreMedication)
* subject only Reference(SVUHPatient)
* encounter 1..1 MS
* encounter only Reference(TransferEncounter)
* requester 1..1 MS
* requester only Reference(MyKRCoreMedicalDoctor)

// 샘플에 있는 항목을 필수로
* authoredOn 1..1 MS
* dosageInstruction.text 1..1
* dosageInstruction.timing 1..1
* dosageInstruction.timing.repeat 1..1
* dosageInstruction.timing.repeat.frequency 1..1
* dosageInstruction.timing.repeat.period 1..1
* dosageInstruction.timing.repeat.periodUnit 1..1
* dosageInstruction.timing.repeat.when 1..* MS