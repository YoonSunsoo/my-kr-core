import json, sys, os

pkg = os.path.expanduser("~/.fhir/packages/hl7.fhir.kr.core#1.0.2/package")
sd_id = sys.argv[1]  # 예: jp-patient
sd = json.load(open(f"{pkg}/StructureDefinition-{sd_id}.json"))

print(f"# {sd['name']}  (base: {sd['baseDefinition'].split('/')[-1]})\n")
print("| path | card | MS | type / binding / fixed |")
print("|---|---|---|---|")

for e in sd["differential"]["element"]:
    path = e["id"]
    if "min" in e or "max" in e:
        card = f"{e.get('min','(base)')}..{e.get('max','(base)')}"
    else:
        card = ""
    ms = "✔" if e.get("mustSupport") else ""
    info = []
    if "type" in e:
        for t in e["type"]:
            prof = ",".join(p.split("/")[-1] for p in t.get("profile", []))
            tgt = ",".join(p.split("/")[-1] for p in t.get("targetProfile", []))
            s = t["code"]
            if prof: s += f"({prof})"
            if tgt:  s += f"→{tgt}"
            info.append(s)
    if "binding" in e:
        b = e["binding"]
        info.append(f"binding:{b.get('valueSet','').split('/')[-1]} [{b['strength']}]")
    for k, v in e.items():
        if k.startswith(("fixed", "pattern")):
            info.append(f"{k}={json.dumps(v, ensure_ascii=False)}")
    if not card and not ms and not info and any(k in e for k in ("short", "definition", "comment")):
        info.append("(설명만 변경)")
    print(f"| {path} | {card} | {ms} | {'; '.join(info)} |")