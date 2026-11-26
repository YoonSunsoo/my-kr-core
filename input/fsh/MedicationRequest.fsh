Alias: $KRCoreMedicationRequest = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-medicationrequest
Alias: $mr-category = http://terminology.hl7.org/CodeSystem/medicationrequest-category
Alias: $ucum = http://unitsofmeasure.org

// ===== 퇴원약 1: 라식스정 40mg 1정, 1일 1회 아침 =====
Instance: medicationrequest-lasix
InstanceOf: DischargeMedicationRequest
Usage: #example
Title: "退院処方：ラシックス錠40mg"
Description: "1回1錠、1日1回朝"

* status = #active
* intent = #order
* category = $mr-category#discharge "Discharge"
* medicationReference = Reference(medication-lasix-40mg)
* subject = Reference(patient-kim-sunja)
* encounter = Reference(encounter-admission-svuh)
* authoredOn = "2026-11-16T09:00:00+09:00"
* requester = Reference(practitioner-lee-jeonghun)
* dosageInstruction.text = "1 tablet once daily in the morning"
* dosageInstruction.timing.repeat.frequency = 1
* dosageInstruction.timing.repeat.period = 1
* dosageInstruction.timing.repeat.periodUnit = #d
* dosageInstruction.timing.repeat.when = #MORN
* dosageInstruction.doseAndRate.doseQuantity = 1 $ucum#{tbl} "tablet"

// ===== 퇴원약 2: 콩브럭정2.5mg 1정, 1일 1회 아침 =====
Instance: medicationrequest-conbloc
InstanceOf: DischargeMedicationRequest
Usage: #example
Title: "退院処方：コンブロック錠2.5mg"
Description: "1回1錠、1日1回朝"

* status = #active
* intent = #order
* category = $mr-category#discharge "Discharge"
* medicationReference = Reference(medication-conbloc-2-5mg)
* subject = Reference(patient-kim-sunja)
* encounter = Reference(encounter-admission-svuh)
* authoredOn = "2026-11-16T09:00:00+09:00"
* requester = Reference(practitioner-lee-jeonghun)
* dosageInstruction.text = "1 tablet once daily in the morning"
* dosageInstruction.timing.repeat.frequency = 1
* dosageInstruction.timing.repeat.period = 1
* dosageInstruction.timing.repeat.periodUnit = #d
* dosageInstruction.timing.repeat.when = #MORN
* dosageInstruction.doseAndRate.doseQuantity = 1 $ucum#{tbl} "tablet"