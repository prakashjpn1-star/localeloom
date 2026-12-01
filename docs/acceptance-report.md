# Acceptance evidence

This is the design baseline. Each check is scheduled for the application implementation stage. Store the actual command, input/build digests, seed, expected result, observed result and evidence path when a check is run. Use the [evidence schema](../schemas/shared/acceptance-evidence.schema.json).

| Check | Required result | Status | Observed evidence |
| --- | --- | --- | --- |
| LL-A01 | Import malformed trees, duplicate message IDs, wrong variable types and missing other branches. No partial catalogue becomes selected. | NOT RUN | Pending implementation |
| LL-A02 | Generate 300 small message trees and compare validation/evaluation with an independent recursive interpreter. Include nested selections and plural counts at every declared boundary. | NOT RUN | Pending implementation |
| LL-A03 | Approve a target, change punctuation in the source and race a second approval against that change. The old approval remains historical and the changed source requires review. | NOT RUN | Pending implementation |
| LL-A04 | Reuse translations across equal and unequal source branches. Only exact source/target/policy identity preserves approval; similar wording remains a candidate. | NOT RUN | Pending implementation |
| LL-A05 | Test fallback cycles, missing fallback targets and valid chains. Example rendering and exported package must identify the same final source locale and branch. | NOT RUN | Pending implementation |
| LL-A06 | Publish two locales with one stale message, then resolve it and publish. The blocked attempt selects no partial package, and the successful manifest accounts for every required ID. | NOT RUN | Pending implementation |
| LL-A07 | Race translator edits, retry publication after a lost response and terminate during export. Conflicts are explicit and the last complete package remains available. | NOT RUN | Pending implementation |
| LL-A08 | Rebuild a locale package from its manifest in an empty workspace. The output digests, review coverage and fallback origins must be identical. | NOT RUN | Pending implementation |

For performance, record the actual desktop, interpreter, fixture size and shape, configured limits, five runs, the median, slowest result and peak RSS. Preserve failures and interrupted runs with their status. Commands and evidence remain pending until the runtime and independent checker exist.
