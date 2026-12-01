# Product and software requirements

Release approved product messages across locales while keeping translations tied to the source text and rules the reviewer actually checked.

A fictional Pune library-kiosk team maintains English and Hindi strings for returning books. Placeholders and plural categories use the project’s recorded policies. The examples contain original, short copy.

| Role | Responsibility |
| --- | --- |
| Source editor | Imports catalogues and compares immutable branch revisions. |
| Translator | Makes whole-message target revisions against one source revision. |
| Reviewer | Checks all sample paths and approves exact source, target and policy inputs. |
| Release coordinator | Selects locales, reviews fallbacks and releases a complete manifest. |

## Functional requirements

| ID | Required behaviour | Acceptance |
| --- | --- | --- |
| LL01 | Import catalogues with stable IDs and typed message trees, rejecting unknown node types, duplicate cases and invalid variables. | [LL-A01](acceptance-plan.md#ll-a01) |
| LL02 | Validate all locale-required selection and plural branches, including complete variable coverage and type consistency. | [LL-A01](acceptance-plan.md#ll-a01), [LL-A02](acceptance-plan.md#ll-a02) |
| LL03 | Bind translator work and approval to exact source, target and locale-policy revisions. A stale approval cannot authorise a changed message. | [LL-A03](acceptance-plan.md#ll-a03) |
| LL04 | Compare source branches and classify changed text, changed structure, new messages and retired IDs without merging by similar display text. | [LL-A03](acceptance-plan.md#ll-a03), [LL-A04](acceptance-plan.md#ll-a04) |
| LL05 | Offer cross-branch reuse as a reviewed candidate, preserving original attribution and approval history. | [LL-A04](acceptance-plan.md#ll-a04) |
| LL06 | Evaluate messages with typed variables and the frozen locale rule so reviewers can inspect branch-specific examples. | [LL-A02](acceptance-plan.md#ll-a02), [LL-A05](acceptance-plan.md#ll-a05) |
| LL07 | Resolve explicit fallbacks with cycle detection and show the final origin of every fallback message. | [LL-A05](acceptance-plan.md#ll-a05) |
| LL08 | Block release on missing, stale, structurally invalid or unapproved required messages; show exact blockers per locale. | [LL-A03](acceptance-plan.md#ll-a03), [LL-A06](acceptance-plan.md#ll-a06) |
| LL09 | Support concurrent translator/reviewer sessions and retry-safe release selection, with recovery after interrupted publication. | [LL-A07](acceptance-plan.md#ll-a07) |
| LL10 | Export a complete deterministic locale package and coverage manifest pinned to the source branch and every review decision. | [LL-A06](acceptance-plan.md#ll-a06), [LL-A08](acceptance-plan.md#ll-a08) |

## Runtime and quality

The reference deployment is a single offline Linux desktop with a confirmed preinstalled Python standard-library runtime, SQLite and local browser assets. Multiple user windows share server-side application operations. The headless test interface uses the same application.

20,000 messages, 12 fictional locales and three branches. Target complete release validation under ten seconds. Target peak process memory at most 1 GiB and at most two background workers. The performance targets will be measured after development.

Version identifiers and pinned inputs are part of every completed report. Import preview cannot change selected state. Commands record exact receipts and expected revisions. Publication must survive process interruption and backups must verify every referenced attachment. Fictional data and defined workflow rules are mandatory.

## Release slices

First build typed messages and the independent evaluator. Add source branching, translation revisions and approval invalidation. Then implement fallback decisions, coverage review and package publication. Target 20,000 source messages across 12 fictional locales and three source branches, with a release validation below ten seconds. Optional growth includes additional explicit locale policies and release-specific terminology review, with existing approvals remaining tied to their original rules.
