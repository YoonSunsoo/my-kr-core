Profile: MyKRCoreBodyWeight
Parent: $KRCoreBodyWeight
Id: my-kr-core-body-weight
Title: "My KR Core Body Weight"
Description: "体重。KR Core Body Weightを親とし、入院の参照と測定日時を必須とする"

* subject only Reference(SVUHPatient)
* encounter 1..1 MS
* encounter only Reference(TransferEncounter)
* effective[x] 1..1 MS
* effective[x] only dateTime
