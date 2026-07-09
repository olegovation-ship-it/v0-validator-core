#!/usr/bin/env python3
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
PROOF_DIR = ROOT / "proof_mirrors"
MANIFEST = ROOT / "manifests" / "theorem_manifest.json"

BANNED = [
    r"\bsorry\b",
    r"\badmit\b",
    r"\baxiom\b",
    r"\bAdmitted\b"
]

def read(path):
    return path.read_text(encoding="utf-8")

def main():
    files = list(PROOF_DIR.glob("*.lean")) + list(PROOF_DIR.glob("*.v"))
    failed = False

    for path in files:
        text = read(path)
        for pat in BANNED:
            if re.search(pat, text):
                print(f"FAIL banned token {pat} in {path}")
                failed = True

    manifest = json.loads(read(MANIFEST))
    names = manifest["theorems"]
    combined = "\n".join(read(p) for p in files)

    for name in names:
        if name not in combined:
            print(f"FAIL missing theorem name: {name}")
            failed = True

    if failed:
        sys.exit(1)

    print("PASS static audit: no banned proof placeholders and theorem manifest names found.")

if __name__ == "__main__":
    main()
