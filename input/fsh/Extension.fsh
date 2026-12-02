// =============================================
// 전원정보 Extension (복합)
// =============================================
Extension: TransferInformation
Id: transfer-information
Title: "Transfer Information"
Description: "転院情報（転院の種類と理由）。Encounterに付ける"
Context: Encounter
* ^experimental = true
* extension contains
    type 1..1 and
    typeDetail 0..1 and
    reason 1..1

// 방식 B: type(Coding) + typeDetail(string)
* extension[type] ^short = "転院の種類"
* extension[type].value[x] only Coding
* extension[type].value[x] from TransferTypeVS (required)
* extension[typeDetail] ^short = "転院の種類が other の場合の説明"
* extension[typeDetail].value[x] only string

// 방식 A: reason(CodeableConcept, text로 설명)
* extension[reason] ^short = "転院の理由"
* extension[reason].value[x] only CodeableConcept
* extension[reason].value[x] from TransferReasonVS (required)
* extension[reason].value[x] obeys transfer-reason-other-text

// 규칙 1은 Extension 전체에 건다 (type과 typeDetail 두 칸을 같이 봐야 하니까)
* obeys transfer-type-other-detail

// =============================================
// Invariant (규칙식)
// =============================================
Invariant: transfer-type-other-detail
Description: "転院の種類が other の場合、typeDetail で内容を説明しなければならない"
Severity: #error
Expression: "extension('type').value.ofType(Coding).where(code = 'other').exists() implies extension('typeDetail').exists()"

Invariant: transfer-reason-other-text
Description: "転院の理由が other の場合、text で内容を説明しなければならない"
Severity: #error
Expression: "coding.where(code = 'other').exists() implies text.exists()"