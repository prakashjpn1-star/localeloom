# JSON Schema catalogue

These version-1 formats describe the proposed wire and publication contracts. The application separately checks version references, unique keys, assigned roles and exact domain invariants.

| Schema | Purpose |
| --- | --- |
| [Command](command.schema.json) | Typed envelope for a version-controlled mutation. |
| [publication-manifest](publication-manifest.schema.json) | Shared outer package contract. Validate normalised relative paths with no traversal/symlinks, unique paths, complete SHA-256 and exact file lengths before selection. |
| [catalogue](catalogue.schema.json) | Canonical source trees. Validate variable references, distinct branch/control IDs, case completeness, scope and nesting bounds separately. Case arrays preserve duplicate diagnostics before validation. |
| [translation](translation.schema.json) | A full target tree bound to a source revision. Approval additionally pins exact source digest, target digest and locale-policy digest. |
| [release-selection](release-selection.schema.json) | Explicit requested cells and reviewed fallback graph. Baseline validates finite acyclic paths and requires approved matching terminal content for every cell. |
| [coverage-cell](coverage-cell.schema.json) | Per-locale/message manifest evidence. A successful release contains only approved native or approved fallback cells and exact terminal origins. |
| [preview-expectation](preview-expectation.schema.json) | Static expected rendering for the original library-kiosk example. Unicode text is preserved exactly. |

Use decimal strings for large integers. Fractions reduce to canonical numerator and positive denominator before storage or hashing. Imports report invalid types and missing fields without guessing defaults.
