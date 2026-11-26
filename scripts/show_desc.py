import json, sys, os

pkg = os.path.expanduser("~/.fhir/packages/hl7.fhir.kr.core#1.0.2/package")
sd_id = sys.argv[1]            # 예: jp-patient
targets = sys.argv[2:]         # 예: Patient.identifier.system

sd = json.load(open(f"{pkg}/StructureDefinition-{sd_id}.json"))
for e in sd["differential"]["element"]:
    if e["id"] in targets:
        print(f"===== {e['id']} =====")
        for k in ("short", "definition", "comment"):
            if k in e:
                print(f"[{k}]\n{e[k]}\n")