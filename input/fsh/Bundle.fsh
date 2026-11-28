Instance: bundle-transfer-summary-kim-sunja
InstanceOf: TransferSummaryBundle
Usage: #example
Title: "回送書Bundle：Kim Sun-ja（2026-11-16）"
Description: "回送書（Composition）と参照されるすべてのリソースをまとめたドキュメント"

* identifier.system = "https://yoonsunsoo.github.io/my-kr-core/sid/svuh-document-id"
* identifier.value = "TS-20261116-0001"
* type = #document
* timestamp = "2026-11-16T09:30:00+09:00"

// 1번째는 반드시 Composition (문서 규칙)
* entry[0].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Composition/composition-transfer-summary-kim-sunja"
* entry[0].resource = composition-transfer-summary-kim-sunja

// Composition이 가리키는 리소스들 (+ 그 리소스들이 또 가리키는 것)
* entry[1].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Patient/patient-kim-sunja"
* entry[1].resource = patient-kim-sunja
* entry[2].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Encounter/encounter-admission-svuh"
* entry[2].resource = encounter-admission-svuh
* entry[3].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Practitioner/practitioner-lee-jeonghun"
* entry[3].resource = practitioner-lee-jeonghun
* entry[4].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Organization/org-svuh"
* entry[4].resource = org-svuh
* entry[5].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Condition/condition-heart-failure"
* entry[5].resource = condition-heart-failure
* entry[6].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Condition/condition-pressure-ulcer"
* entry[6].resource = condition-pressure-ulcer
* entry[7].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Condition/condition-hypertension"
* entry[7].resource = condition-hypertension
* entry[8].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/MedicationRequest/medicationrequest-lasix"
* entry[8].resource = medicationrequest-lasix
* entry[9].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/MedicationRequest/medicationrequest-conbloc"
* entry[9].resource = medicationrequest-conbloc
* entry[10].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Medication/medication-lasix-40mg"
* entry[10].resource = medication-lasix-40mg
* entry[11].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Medication/medication-conbloc-2-5mg"
* entry[11].resource = medication-conbloc-2-5mg
* entry[12].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/AllergyIntolerance/allergy-penicillins"
* entry[12].resource = allergy-penicillins
* entry[13].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Observation/observation-bodyweight-20261116"
* entry[13].resource = observation-bodyweight-20261116
* entry[14].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Observation/observation-fall-risk-20261116"
* entry[14].resource = observation-fall-risk-20261116
* entry[15].fullUrl = "https://yoonsunsoo.github.io/my-kr-core/Consent/consent-transfer-kim-sunja"
* entry[15].resource = consent-transfer-kim-sunja