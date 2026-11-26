Profile: MyKRCoreMedicalDoctorRole
Parent: $KRCoreMedicalDoctorRole
Id: my-kr-core-medical-doctor-role
Title: "My KR Core Medical Doctor Role"
Description: "医師の役割。KR Core Medical Doctor Roleを親とし、医師と医療機関の参照を必須とする"

* practitioner 1..1 MS
* practitioner only Reference(MyKRCoreMedicalDoctor)
* organization 1..1 MS  