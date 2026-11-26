Alias: $KRCoreMedication = http://www.hl7korea.or.kr/fhir/krcore/StructureDefinition/krcore-medication
Alias: $hira-edi-med = http://www.hl7korea.or.kr/CodeSystem/hira-edi-medication
Alias: $atc = http://www.whocc.no/atc

// ===== 라식스정 40mg =====
Instance: medication-lasix-40mg
InstanceOf: MyKRCoreMedication
Usage: #example
Title: "医薬品：ラシックス錠40mg"
Description: "フロセミド40mg錠（EDIコード 652100200）"

* code.coding[EDI] = $hira-edi-med#652100200 "라식스정(푸로세미드)_(40mg/1정)"
* code.text = "Lasix 40 mg tablet"
* ingredient.itemCodeableConcept.coding[ATC] = $atc#C03CA01 "furosemide"

// ===== 콩브럭정2.5mg =====
Instance: medication-conbloc-2-5mg
InstanceOf: MyKRCoreMedication
Usage: #example
Title: "医薬品：コンブロック錠2.5mg"
Description: "ビソプロロールフマル酸塩2.5mg錠（EDIコード 620500110）"

* code.coding[EDI] = $hira-edi-med#620500110 "콩브럭정2.5밀리그램(비소프롤롤푸마르산염)_(2.5mg/1정)"
* code.text = "Conbloc 2.5 mg tablet"
* ingredient.itemCodeableConcept.coding[ATC] = $atc#C07AB07 "bisoprolol"