Alias: $KRCoreMedicalDoctor = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-medical-doctor
Alias: $mohw-qual = http://www.hl7korea.or.kr/CodeSystem/mohw-practitioner-qualification-types

Instance: practitioner-lee-jeonghun
InstanceOf: MyKRCoreMedicalDoctor
Usage: #example
Title: "医師：Lee Jeong-hun"
Description: "回送元の循環器内科医師（仮想）"

// B5 의사 성명
* name.text = "Lee Jeong-hun"
* name.family = "Lee"
* name.given = "Jeong-hun"

// B6 의사 면허번호
* qualification.identifier[MOHW].system = "http://www.hl7korea.or.kr/Identifier/mohw-md-license-id"
* qualification.identifier[MOHW].value = "000001"

// 자격 종류
* qualification.code = $mohw-qual#의사 "의사"