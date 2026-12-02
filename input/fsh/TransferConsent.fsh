Alias: $consentscope = http://terminology.hl7.org/CodeSystem/consentscope

Profile: TransferConsent
Parent: Consent
Id: transfer-consent
Title: "Transfer Consent"
Description: "転院（紹介・回送）への同意。基本のFHIR R4 Consentを親とする"

// 무엇에 대한 동의인지: 치료
* scope = $consentscope#treatment

// 동의서 종류: 환자 동의서 1개
* category 1..1 MS
* category = $loinc#59284-0

// 누구의 동의인지
* patient 1..1 MS
* patient only Reference(SVUHPatient)

// 언제, 누가, 어느 기관에서
* dateTime 1..1 MS
* performer 1..* MS
* organization 1..1 MS

// 어떤 동의서 양식인지 (ppc-1을 policy로 충족)
* policy 1..1 MS
* policy.uri 1..1 MS

// 동의 내용: 허락(permit) + 무엇에 대한 것인지
* provision 1..1 MS
* provision.type 1..1 MS
* provision.type = #permit
* provision.code 1..* MS
* provision.code.text 1..1 MS