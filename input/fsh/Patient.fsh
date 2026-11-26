// ===== Alias =====
Alias: $KRCorePatient = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-patient
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $v2-0131 = http://terminology.hl7.org/CodeSystem/v2-0131
Alias: $v3-MaritalStatus = http://terminology.hl7.org/CodeSystem/v3-MaritalStatus
Alias: $v3-ReligiousAffiliation = http://terminology.hl7.org/CodeSystem/v3-ReligiousAffiliation
Alias: $bcp47 = urn:ietf:bcp:47

// ===== 환자: Kim Sun-ja =====
Instance: patient-kim-sunja
InstanceOf: SVUHPatient
Usage: #example
Title: "患者：Kim Sun-ja"
Description: "心不全で入院後、療養病院へ回送される82歳女性の仮想患者"

// A1 환자 ID (내 슬라이스 svuhId)
* identifier[svuhId].type = $v2-0203#MR "Medical record number"
* identifier[svuhId].system = "https://yoonsunsoo.github.io/my-kr-core/sid/svuh-patient-id"
* identifier[svuhId].value = "00987654"

// A2 성명
* name.text = "Kim Sun-ja"
* name.family = "Kim"
* name.given = "Sun-ja"

// A5 연락처
* telecom[Phone].system = #phone
* telecom[Phone].value = "010-0000-1234"
* telecom[Phone].use = #mobile

// A4 성별, A3 생년월일
* gender = #female  
* birthDate = "1944-03-15"

// A7 주소
* address.extension[krcore-roadNameAddress].extension[district].valueString = "Virtual-gu, Seoul"
* address.extension[krcore-roadNameAddress].extension[roadName].valueString = "Virtual-ro"
* address.extension[krcore-roadNameAddress].extension[detailedAddress].valueString = "12, 101-202"
* address.text = "101-202, 12 Virtual-ro, Virtual-gu, Seoul"
* address.city = "Seoul"
* address.postalCode = "00000"
* address.country = "KR"

// A10 결혼 상태
* maritalStatus = $v3-MaritalStatus#W "Widowed"

// A10 종교 (내 Profile의 religion 칸: url은 SUSHI가 채움)
* extension[religion].valueCodeableConcept = $v3-ReligiousAffiliation#1029 "Mahayana"
* extension[religion].valueCodeableConcept.text = "Buddhism"

// A9 보호자
* contact.relationship = $v2-0131#N "Next-of-Kin"
* contact.relationship.text = "Son"
* contact.name.text = "Park Min-su"
* contact.telecom.system = #phone
* contact.telecom.value = "010-0000-5678"

// A10 사용 언어
* communication.language = $bcp47#ko "Korean"
* communication.preferred = true