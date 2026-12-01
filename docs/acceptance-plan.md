# Acceptance and independent checks

Generate 300 bounded trees with frozen policies and nested SELECT/PLURAL. Compare the production path-signature solver and iterative evaluator with an independently written recursive interpreter that visits each corresponding case directly and evaluates explicit truth tables. Include absent variables, duplicate branches and zero/one/other boundaries. Rebuild release manifests in an empty workspace.

Each acceptance ID below is proposed work. Record the eventual command, expected outcome, observed evidence, input digest, software revision, configuration and seed. Use injected clocks and explicit transaction barriers for time and races. All cases are NOT RUN until the implementation supplies evidence.

## LL-A01

Import malformed trees, duplicate message IDs, wrong variable types and missing other branches. No partial catalogue becomes selected.

## LL-A02

Generate 300 small message trees and compare validation/evaluation with an independent recursive interpreter. Include nested selections and plural counts at every declared boundary.

## LL-A03

Approve a target, change punctuation in the source and race a second approval against that change. The old approval remains historical and the changed source requires review.

## LL-A04

Reuse translations across equal and unequal source branches. Only exact source/target/policy identity preserves approval; similar wording remains a candidate.

## LL-A05

Test fallback cycles, missing fallback targets and valid chains. Example rendering and exported package must identify the same final source locale and branch.

## LL-A06

Publish two locales with one stale message, then resolve it and publish. The blocked attempt selects no partial package, and the successful manifest accounts for every required ID.

## LL-A07

Race translator edits, retry publication after a lost response and terminate during export. Conflicts are explicit and the last complete package remains available.

## LL-A08

Rebuild a locale package from its manifest in an empty workspace. The output digests, review coverage and fallback origins must be identical.
