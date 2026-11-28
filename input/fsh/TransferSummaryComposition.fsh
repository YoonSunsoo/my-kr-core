Profile: TransferSummaryComposition
Parent: Composition
Id: transfer-summary-composition
Title: "Transfer Summary Composition"
Description: "回送書（転院時の要約）。基本のFHIR R4 Compositionを親とする"

// 문서 종류: 전원 요약 (LOINC)
* type = $loinc#18761-7

// 누구의, 어느 입원의, 누가 쓴, 어느 기관의 문서인지
* subject 1..1 MS
* subject only Reference(SVUHPatient)
* encounter 1..1 MS
* encounter only Reference(TransferEncounter)
* author 1..* MS
* author only Reference(MyKRCoreMedicalDoctor)
* custodian 1..1 MS

// ===== 섹션 슬라이스: 섹션 code로 구분 =====
* section 1..* MS
* section.code 1..1 MS
* section ^slicing.discriminator.type = #pattern
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section contains
    clinicalCourse 1..1 MS and
    carePlan 1..1 MS and
    diagnoses 1..1 MS and
    pastHistory 1..1 MS and
    dischargeMedications 1..1 MS and
    allergies 1..1 MS and
    nursing 1..1 MS and
    consent 1..1 MS

// 서술문 섹션 (D5, D6)
* section[clinicalCourse].code = TransferSummarySectionCS#clinical-course
* section[clinicalCourse].text 1..1 MS
* section[carePlan].code = TransferSummarySectionCS#care-plan
* section[carePlan].text 1..1 MS

// 리소스를 가리키는 섹션
* section[diagnoses].code = TransferSummarySectionCS#diagnoses
* section[diagnoses].entry 1..* MS
* section[diagnoses].entry only Reference(MyKRCoreEncounterDiagnosis)

* section[pastHistory].code = TransferSummarySectionCS#past-history
* section[pastHistory].entry 1..* MS
* section[pastHistory].entry only Reference(PastHistoryCondition)

* section[dischargeMedications].code = TransferSummarySectionCS#discharge-medications
* section[dischargeMedications].entry 1..* MS
* section[dischargeMedications].entry only Reference(DischargeMedicationRequest)

* section[allergies].code = TransferSummarySectionCS#allergies
* section[allergies].entry 1..* MS
* section[allergies].entry only Reference(MyKRCoreAllergyIntolerance)

* section[nursing].code = TransferSummarySectionCS#nursing
* section[nursing].entry 1..* MS
* section[nursing].entry only Reference(MyKRCoreBodyWeight or FallRiskObservation)

* section[consent].code = TransferSummarySectionCS#consent
* section[consent].entry 1..1 MS
* section[consent].entry only Reference(TransferConsent)