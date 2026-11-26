Alias: $KRCoreMedicalDoctorRole = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-medical-doctor-role
Alias: $practitioner-role = http://terminology.hl7.org/CodeSystem/practitioner-role
Alias: $hira-dept = http://www.hl7korea.or.kr/CodeSystem/hira-medical-department

Instance: practitionerrole-lee-jeonghun-svuh
InstanceOf: MyKRCoreMedicalDoctorRole
Usage: #example
Title: "医師の役割：Lee Jeong-hun（内科）"
Description: "Seoul Virtual University Hospitalにおける内科医師としての役割（仮想）"

// 누가 (Practitioner 가리키기)
* practitioner = Reference(practitioner-lee-jeonghun)

// 어디서 (Organization 가리키기)
* organization = Reference(org-svuh)

// 무슨 역할 (KR Core pattern: doctor)
* code[MDRole] = $practitioner-role#doctor "Doctor"

// B7 진료과
* specialty.coding[HIRA] = $hira-dept#01 "내과"