Profile: TransferEncounter
Parent: $KRCoreEncounter
Id: transfer-encounter
Title: "Transfer Encounter"
Description: "転院（紹介・回送）で終了する入院のEncounter。KR Core Encounterを親とし、転院情報Extensionを必須とする"

// 전원정보 Extension을 칸으로 붙이기 (목표 4의 준비)
* extension contains TransferInformation named transferInformation 1..1 MS

// 샘플에 있는 항목을 필수로
* subject 1..1 MS
* participant 1..* MS
* participant.type 1..* MS
* participant.individual 1..1 MS
* period 1..1 MS
* period.start 1..1 MS
* period.end 1..1 MS
* serviceProvider 1..1 MS
* hospitalization 1..1 MS
* hospitalization.destination 1..1 MS