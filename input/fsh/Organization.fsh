Alias: $KRCoreOrganization = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-healthcare-organization
Alias: $hira-org-type = http://www.hl7korea.or.kr/CodeSystem/hira-healthcare-organization-types

Instance: org-svuh
InstanceOf: $KRCoreOrganization
Usage: #example
Title: "医療機関：Seoul Virtual University Hospital"
Description: "患者を療養病院へ回送する上級総合病院（仮想）"

// B2 요양기관기호
* identifier[HIRA].system = "http://www.hl7korea.or.kr/Identifier/hira-krnpi"
* identifier[HIRA].value = "99000001"

// B1 기관 종류 (C6에서 쓰던 종별 코드)
* type.coding[HIRA] = $hira-org-type#01 "상급종합병원"

// B1 기관명
* name = "Seoul Virtual University Hospital"