# Requirement traceability

The requirement and check IDs are those in the source chapter. All listed checks are planned.

| Requirement | Expected behaviour | Design | Acceptance checks |
| --- | --- | --- | --- |
| LL01 | Import catalogues with stable IDs and typed message trees, rejecting unknown node types, duplicate cases and invalid variables. | [Catalogue import and stable source identity](design/catalogues.md), [Case path and variable validation](design/contract.md) | LL-A01 |
| LL02 | Validate all locale-required selection and plural branches, including complete variable coverage and type consistency. | [Case path and variable validation](design/contract.md), [Typed preview and plural policy](design/render.md) | LL-A01, LL-A02 |
| LL03 | Bind translator work and approval to exact source, target and locale-policy revisions. A stale approval cannot authorise a changed message. | [Branch comparison and cross-branch reuse](design/branches.md), [Case path and variable validation](design/contract.md), [Translation approvals and stale-write handling](design/review.md) | LL-A03 |
| LL04 | Compare source branches and classify changed text, changed structure, new messages and retired IDs without merging by similar display text. | [Branch comparison and cross-branch reuse](design/branches.md), [Catalogue import and stable source identity](design/catalogues.md) | LL-A03, LL-A04 |
| LL05 | Offer cross-branch reuse as a reviewed candidate, preserving original attribution and approval history. | [Branch comparison and cross-branch reuse](design/branches.md), [Translation approvals and stale-write handling](design/review.md) | LL-A04 |
| LL06 | Evaluate messages with typed variables and the frozen locale rule so reviewers can inspect branch-specific examples. | [Typed preview and plural policy](design/render.md) | LL-A02, LL-A05 |
| LL07 | Resolve explicit fallbacks with cycle detection and show the final origin of every fallback message. | [Explicit fallbacks and complete locale release](design/fallback.md) | LL-A05 |
| LL08 | Block release on missing, stale, structurally invalid or unapproved required messages; show exact blockers per locale. | [Explicit fallbacks and complete locale release](design/fallback.md), [Translation approvals and stale-write handling](design/review.md) | LL-A03, LL-A06 |
| LL09 | Support concurrent translator/reviewer sessions and retry-safe release selection, with recovery after interrupted publication. | [Explicit fallbacks and complete locale release](design/fallback.md), [Translation approvals and stale-write handling](design/review.md) | LL-A07 |
| LL10 | Export a complete deterministic locale package and coverage manifest pinned to the source branch and every review decision. | [Explicit fallbacks and complete locale release](design/fallback.md) | LL-A06, LL-A08 |

The [engineering contracts](engineering-contracts.md) cover offline operation, collaboration, acceptance evidence and recovery across every component.
