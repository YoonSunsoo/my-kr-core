Alias: $KRCoreEncounterDiagnosis = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-condition-encounter-diagnosis
Alias: $kcd8 = http://www.hl7korea.or.kr/CodeSystem/kostat-kcd-8
Alias: $krcore-cond-cat = http://www.hl7korea.or.kr/fhir/krcore/CodeSystem/krcore-condition-category-types
Alias: $condition-clinical = http://terminology.hl7.org/CodeSystem/condition-clinical
Alias: $condition-ver-status = http://terminology.hl7.org/CodeSystem/condition-ver-status
Alias: $condition-category = http://terminology.hl7.org/CodeSystem/condition-category

// =============================================
// E1 심부전 (이번 입원의 진단)
// =============================================
Instance: condition-heart-failure
InstanceOf: MyKRCoreEncounterDiagnosis
Usage: #example
Title: "診断：うっ血性心不全"
Description: "今回入院時の診断（KCD-8 I50.08）"

* clinicalStatus = $condition-clinical#active "Active"
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* category[EnctrDiag] = $krcore-cond-cat#진단 "진단"
* code.coding[KCD-8] = $kcd8#I50.08 "기타 및 상세불명의 울혈성 심부전"
* code.text = "Congestive heart failure"
* subject = Reference(patient-kim-sunja)
* encounter = Reference(encounter-admission-svuh)
* recordedDate = "2026-11-02T15:00:00+09:00"
* asserter = Reference(practitioner-lee-jeonghun)

// =============================================
// F7 욕창 2단계 (입원 중 발생)
// =============================================
Instance: condition-pressure-ulcer
InstanceOf: MyKRCoreEncounterDiagnosis
Usage: #example
Title: "診断：褥瘡（ステージ2）"
Description: "入院中に仙骨部に発生した褥瘡（KCD-8 L89.1）"

* clinicalStatus = $condition-clinical#active "Active"
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* category[EnctrDiag] = $krcore-cond-cat#진단 "진단"
* code.coding[KCD-8] = $kcd8#L89.1 "욕창궤양 및 압박부위 제2단계"
* code.text = "Pressure ulcer, stage 2"
* bodySite.text = "Sacrum"
* subject = Reference(patient-kim-sunja)
* encounter = Reference(encounter-admission-svuh)
* onsetDateTime = "2026-11-09T09:00:00+09:00"
* recordedDate = "2026-11-09T09:00:00+09:00"
* note.text = "Size 2.0 x 1.5 cm"

// =============================================
// E2 고혈압 (과거력) ※ 지금은 기본 R4 Condition
// =============================================
Instance: condition-hypertension
InstanceOf: Condition
Usage: #example
Title: "既往歴：本態性高血圧"
Description: "既往歴（KCD-8 I10）。後で独自の既往歴Profileに変更予定"

* clinicalStatus = $condition-clinical#active "Active"
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* category = $condition-category#problem-list-item "Problem List Item"
* code.coding[0] = $kcd8#I10 "본태성(원발성) 고혈압"
* code.text = "Essential hypertension"
* subject = Reference(patient-kim-sunja)