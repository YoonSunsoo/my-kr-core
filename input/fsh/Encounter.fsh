Alias: $KRCoreEncounter = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-encounter
Alias: $v3-ActCode = http://terminology.hl7.org/CodeSystem/v3-ActCode
Alias: $v3-ParticipationType = http://terminology.hl7.org/CodeSystem/v3-ParticipationType

Instance: encounter-admission-svuh
InstanceOf: TransferEncounter
Usage: #example
Title: "入院：Seoul Virtual University Hospital（2026-11-02〜11-16）"
Description: "急性非代償性心不全による入院。急性期治療終了後、療養病院へ回送"

// 상태: 퇴원까지 끝난 입원
* status = #finished

// D4 입원 구분
* class = $v3-ActCode#IMP "inpatient encounter"

// 누구의 입원인지
* subject = Reference(patient-kim-sunja)

// 담당 의사
* participant.type = $v3-ParticipationType#ATND "attender"
* participant.individual = Reference(practitioner-lee-jeonghun)

// D4 입원 기간 (D2 전원일 = 퇴원일)
* period.start = "2026-11-02T14:00:00+09:00"
* period.end = "2026-11-16T10:00:00+09:00"

// 입원한 병원
* serviceProvider = Reference(org-svuh)

// D4 행선지
* hospitalization.destination.display = "Virtual Long-term Care Hospital"

// D1 전원 종류 + D3 전원 사유 (내 Extension)
* extension[transferInformation].extension[type].valueCoding = TransferTypeCS#back-referral "Back-referral"
* extension[transferInformation].extension[reason].valueCodeableConcept = TransferReasonCS#acute-care-completed "Acute care completed"