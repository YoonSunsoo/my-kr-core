// =============================================
// 전원 종류 ValueSet
// =============================================
ValueSet: TransferTypeVS
Id: transfer-type
Title: "Transfer Type"
Description: "転院の種類として使用できるコードの集合"
* ^experimental = true
* include codes from system TransferTypeCS

// =============================================
// 전원 사유 ValueSet
// =============================================
ValueSet: TransferReasonVS
Id: transfer-reason
Title: "Transfer Reason"
Description: "転院の理由として使用できるコードの集合"
* ^experimental = true
* include codes from system TransferReasonCS