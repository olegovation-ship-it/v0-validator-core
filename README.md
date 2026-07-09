# V0 Validator Core

Proof-carrying registry checker for guarded partial predication, DLE, residual obstruction, and finite-model witness validation.

## CI status

This repository contains the v0.11-ci GitHub Actions verification package.

A true compiler-backed freeze requires all GitHub Actions jobs to pass:

- static-and-schema
- lean
- coq
- freeze-readiness

If all jobs are green, the next artifact is v0.12 Compiler-Passed Freeze.
If Lean or Coq fails, the next artifact is v0.12 Mechanization Repair Patch.
