Profile: TransferSummaryBundle
Parent: Bundle
Id: transfer-summary-bundle
Title: "Transfer Summary Bundle"
Description: "回送書のドキュメントBundle。最初のentryはTransferSummaryComposition"

* identifier 1..1 MS
* type = #document
* timestamp 1..1 MS
* entry 1..* MS
* entry.fullUrl 1..1 MS
* entry.resource 1..1 MS