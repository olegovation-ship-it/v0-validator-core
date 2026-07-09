#!/usr/bin/env python3
import argparse
import json
import pathlib
import sys

def load(path):
    return json.loads(pathlib.Path(path).read_text(encoding="utf-8"))

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--schema", required=True)
    parser.add_argument("--model", required=True)
    args = parser.parse_args()

    schema = load(args.schema)
    model = load(args.model)

    for key in schema["required_top_level_keys"]:
        if key not in model:
            print(f"FAIL missing top-level key: {key}")
            sys.exit(1)

    allowed_sorts = set(schema["carrier_sorts"])
    for carrier, sort in model["carriers"].items():
        if sort not in allowed_sorts:
            print(f"FAIL invalid carrier sort: {carrier} -> {sort}")
            sys.exit(1)

    registers = set(model["registers"])
    carriers = set(model["carriers"])

    for atom in model["dom_has"]:
        if atom["carrier"] not in carriers:
            print(f"FAIL dom_has unknown carrier: {atom}")
            sys.exit(1)
        if atom["register"] not in registers:
            print(f"FAIL dom_has unknown register: {atom}")
            sys.exit(1)

    allowed_links = set(schema["link_types"])
    for link in model["links"]:
        if link["type"] not in allowed_links:
            print(f"FAIL invalid link type: {link}")
            sys.exit(1)
        if link["register"] not in registers:
            print(f"FAIL link unknown register: {link}")
            sys.exit(1)

    print("PASS schema validation.")

if __name__ == "__main__":
    main()
