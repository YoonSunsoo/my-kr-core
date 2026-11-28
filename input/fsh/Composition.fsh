Instance: composition-transfer-summary-kim-sunja
InstanceOf: TransferSummaryComposition
Usage: #example
Title: "回送書：Kim Sun-ja（2026-11-16）"
Description: "Seoul Virtual University HospitalからVirtual Long-term Care Hospitalへの回送書"

* status = #final
* type = $loinc#18761-7 "Transfer summary note"
* subject = Reference(patient-kim-sunja)
* encounter = Reference(encounter-admission-svuh)
* date = "2026-11-16T09:30:00+09:00"
* author = Reference(practitioner-lee-jeonghun)
* title = "Transfer Summary (Back-referral)"
* custodian = Reference(org-svuh)

// ===== D5 입원 경과와 현재 상태 (서술문) =====
* section[clinicalCourse].title = "Clinical course and current status"
* section[clinicalCourse].code = TransferSummarySectionCS#clinical-course "Clinical course and current status"
* section[clinicalCourse].text.status = #additional
* section[clinicalCourse].text.div = """
<div xmlns="http://www.w3.org/1999/xhtml">
  <p>Admitted for acute decompensated heart failure. Dyspnea improved after IV furosemide and oxygen therapy.
  Body weight decreased from 57.1 kg to 52.3 kg. Currently stable, SpO2 97% on room air.
  Mild cognitive impairment at baseline.</p>
</div>
"""

// ===== D6 요청사항과 계획 (서술문) =====
* section[carePlan].title = "Care plan and requests"
* section[carePlan].code = TransferSummarySectionCS#care-plan "Care plan and requests"
* section[carePlan].text.status = #additional
* section[carePlan].text.div = """
<div xmlns="http://www.w3.org/1999/xhtml">
  <ol>
    <li>Continue discharge medications.</li>
    <li>Measure body weight every morning.</li>
    <li>Pressure ulcer dressing; reposition every 2 hours.</li>
    <li>Cardiology outpatient follow-up at our hospital in 2 weeks.</li>
    <li>Refer back if: weight gain of 2 kg or more within 3 days, dyspnea at rest, SpO2 below 90%, or systolic BP below 90 mmHg.</li>
  </ol>
</div>
"""

// ===== 리소스를 가리키는 섹션 =====
* section[diagnoses].title = "Diagnoses"
* section[diagnoses].code = TransferSummarySectionCS#diagnoses "Diagnoses"
* section[diagnoses].entry[0] = Reference(condition-heart-failure)
* section[diagnoses].entry[1] = Reference(condition-pressure-ulcer)

* section[pastHistory].title = "Past history"
* section[pastHistory].code = TransferSummarySectionCS#past-history "Past history"
* section[pastHistory].entry = Reference(condition-hypertension)

* section[dischargeMedications].title = "Discharge medications"
* section[dischargeMedications].code = TransferSummarySectionCS#discharge-medications "Discharge medications"
* section[dischargeMedications].entry[0] = Reference(medicationrequest-lasix)
* section[dischargeMedications].entry[1] = Reference(medicationrequest-conbloc)

* section[allergies].title = "Allergies and intolerances"
* section[allergies].code = TransferSummarySectionCS#allergies "Allergies and intolerances"
* section[allergies].entry = Reference(allergy-penicillins)

* section[nursing].title = "Nursing information"
* section[nursing].code = TransferSummarySectionCS#nursing "Nursing information"
* section[nursing].entry[0] = Reference(observation-bodyweight-20261116)
* section[nursing].entry[1] = Reference(observation-fall-risk-20261116)

* section[consent].title = "Consent"
* section[consent].code = TransferSummarySectionCS#consent "Consent"
* section[consent].entry = Reference(consent-transfer-kim-sunja)