Alias: $patient-religion = http://hl7.org/fhir/StructureDefinition/patient-religion

Profile: SVUHPatient
Parent: $KRCorePatient
Id: svuh-patient
Title: "SVUH Patient"
Description: "Seoul Virtual University Hospitalの患者。KR Core Patientを親とし、院内患者IDの体系を固定する"

// ===== 1. 종교: HL7 공식 Extension을 칸으로 붙이기 =====
* extension contains $patient-religion named religion 1..1 MS

// ===== 2. 환자 ID: 슬라이스를 직접 만들기 =====
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains svuhId 1..1 MS
* identifier[svuhId].system = "https://yoonsunsoo.github.io/my-kr-core/sid/svuh-patient-id" (exactly)
* identifier[svuhId].type 1..1 MS
* identifier[svuhId].type = $v2-0203#MR
* identifier[svuhId].value 1..1 MS

// ===== 3. 나머지: 샘플에 있는 항목을 필수로 =====
* name.family 1..1 MS
* name.given 1..* MS
* telecom[Phone] 1..* MS
* telecom[Phone].use 1..1 MS
* address 1..* MS
* address.extension[krcore-roadNameAddress] 1..1 MS
* address.text 1..1 MS
* address.city 1..1 MS
* address.postalCode 1..1 MS
* address.country 1..1 MS
* maritalStatus 1..1 MS
* contact 1..* MS
* contact.relationship 1..* MS
* contact.name 1..1 MS
* contact.telecom 1..* MS
* communication 1..* MS
* communication.preferred 1..1 MS