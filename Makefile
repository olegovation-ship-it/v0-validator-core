.PHONY: manifest lean coq verify clean

manifest:
python3 scripts/static_audit.py
python3 scripts/schema_validate.py --schema schemas/finite_model_schema.json --model examples/sample_finite_model.json

lean:
lake build

coq:
coqc proof_mirrors/V0ValidatorCore.v

verify: manifest lean coq
mkdir -p verification_logs verification_hashes
lean --version | tee verification_logs/lean_version.txt || true
lake --version | tee verification_logs/lake_version.txt || true
coqc --version | tee verification_logs/coq_version.txt || true
sha256sum README.md Makefile lakefile.lean lean-toolchain _CoqProject proof_mirrors/* scripts/* schemas/* examples/* manifests/* | tee verification_hashes/source_manifest_sha256.txt

clean:
rm -rf .lake build verification_logs verification_hashes
