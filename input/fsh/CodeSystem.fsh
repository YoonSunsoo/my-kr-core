// =============================================
// 전원 종류 (의뢰 / 회송 / 기타)
// =============================================
CodeSystem: TransferTypeCS
Id: transfer-type
Title: "Transfer Type"
Description: "転院の種類（紹介・回送・その他）。韓国の診療依頼・回送制度に基づく区分"
* ^caseSensitive = true
* #referral "Referral" "より高度または専門的な診療が必要なため、他の医療機関へ送る（韓国：의뢰）"
* #back-referral "Back-referral" "上級医療機関での治療後、元の医療機関または下位の医療機関へ戻す（韓国：회송）"
* #other "Other" "上記以外の転院。具体的な内容は別途記載する"

// =============================================
// 전원 사유
// =============================================
CodeSystem: TransferReasonCS
Id: transfer-reason
Title: "Transfer Reason"
Description: "転院の理由"
* ^caseSensitive = true
* #acute-care-completed "Acute care completed" "急性期治療が終了したため"
* #advanced-care-needed "Advanced care needed" "より高度な診療が必要なため"
* #long-term-care-needed "Long-term care needed" "長期療養が必要なため"
* #patient-request "Patient or family request" "患者または家族の希望による"
* #other "Other" "上記以外の理由。具体的な内容は別途記載する"