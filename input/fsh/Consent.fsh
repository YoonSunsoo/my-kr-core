Instance: consent-transfer-kim-sunja
InstanceOf: TransferConsent
Usage: #example
Title: "回送同意：Kim Sun-ja（2026-11-14）"
Description: "療養病院への回送について患者本人と長男が同意"

* status = #active
* scope = $consentscope#treatment "Treatment"
* category = $loinc#59284-0 "Patient Consent"
* patient = Reference(patient-kim-sunja)
* dateTime = "2026-11-14T15:00:00+09:00"

// 동의한 사람: 환자 본인 + 장남
* performer[0] = Reference(patient-kim-sunja)
* performer[1].display = "Park Min-su (son)"

// 동의서를 받은 기관
* organization = Reference(org-svuh)

// 동의서 양식 (병원의 문서라서 가상의 병원 도메인. example.org는 예시용 예약 도메인)
* policy.uri = "https://svuh.example.org/policy/transfer-consent"

// 동의 내용
* provision.type = #permit
* provision.code.text = "Back-referral to Virtual Long-term Care Hospital"