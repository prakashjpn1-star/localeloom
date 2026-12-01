# LocaleLoom source chapter

## Purpose and intended users

LocaleLoom is a localisation release workspace for teams maintaining product text in several languages. It is for source editors, translators, reviewers and release coordinators. The team can branch a source release, translate complete messages, compare revisions and see exactly which approvals remain valid. The interesting problem is preserving the relationship between the source meaning, structured message branches and approved translations when releases move at different speeds.

## Complete workflow and core records

A source editor imports a structured message catalogue. Translators work against a frozen source revision and reviewers approve complete target messages. A release coordinator selects a source branch and target locales, reviews missing or stale translations and publishes a package only when every required message passes its contracts. Source corrections and branch merges produce explicit translation-impact reviews.

Core records are source message ID, source revision, typed message tree, locale policy, translation revision, review decision, source branch, release selection, approved fallback and release package. All text is original fictional product copy, with human-entered example translations. Machine translation, external translation services and AI are outside scope. This is release coordination, not a search or document-layout system.

## Exact domain contracts

Messages are typed trees with TEXT, VARIABLE, SELECT and PLURAL nodes. Variable IDs and types are explicit. A SELECT declares exact case keys plus an other branch. A PLURAL uses integer counts and a project-defined locale rule with named categories. The baseline supports zero/one/other or one/other according to a frozen locale policy; it makes no claim to implement every natural-language grammar rule.

Translated prose may reorder variables within a branch, but must preserve their types and occurrence counts for each corresponding case path. SELECT/PLURAL structure and case identities remain aligned to the source; every locale-required case must exist, with no duplicate keys. A locale-only plural category inherits the source other branch's variable contract. Translators approve the complete tree, not isolated text fragments that could make branches inconsistent. A source digest includes variables, cases and text; translation approval pins that exact source digest and the target revision.

Reusing a translation from another branch produces a candidate, not an automatic approval, unless source digest, target digest and locale policy are all identical. Renaming a message's display label does not change its stable ID. Replacing its source text invalidates approval even when only punctuation changes; a reviewer may explicitly approve a new revision after comparison. Fallback is an explicit release decision naming the source and destination locale, and fallback chains must be acyclic.

## Mandatory functional requirements

- LL01 Import catalogues with stable IDs and typed message trees, rejecting unknown node types, duplicate cases and invalid variables. (A01)

- LL02 Validate all locale-required selection and plural branches, including complete variable coverage and type consistency. (A01, A02)

- LL03 Bind translator work and approval to exact source, target and locale-policy revisions. A stale approval cannot authorise a changed message. (A03)

- LL04 Compare source branches and classify changed text, changed structure, new messages and retired IDs without merging by similar display text. (A03, A04)

- LL05 Offer cross-branch reuse as a reviewed candidate, preserving original attribution and approval history. (A04)

- LL06 Evaluate messages with typed variables and the frozen locale rule so reviewers can inspect branch-specific examples. (A02, A05)

- LL07 Resolve explicit fallbacks with cycle detection and show the final origin of every fallback message. (A05)

- LL08 Block release on missing, stale, structurally invalid or unapproved required messages; show exact blockers per locale. (A03, A06)

- LL09 Support concurrent translator/reviewer sessions and retry-safe release selection, with recovery after interrupted publication. (A07)

- LL10 Export a complete deterministic locale package and coverage manifest pinned to the source branch and every review decision. (A06, A08)

## Browser experience

Provide source comparison, a full-message translation editor, branch preview, reviewer queue, locale coverage matrix and release checklist. Plain imported text is rendered as text. Reviewers can provide sample variable values and inspect all cases without executing embedded code. A release coordinator should see the difference between translated, reviewed, stale and deliberately approved fallback content.

## Acceptance cases

- LL-A01 Import malformed trees, duplicate message IDs, wrong variable types and missing other branches. No partial catalogue becomes selected.

- LL-A02 Generate 300 small message trees and compare validation/evaluation with an independent recursive interpreter. Include nested selections and plural counts at every declared boundary.

- LL-A03 Approve a target, change punctuation in the source and race a second approval against that change. The old approval remains historical and the changed source requires review.

- LL-A04 Reuse translations across equal and unequal source branches. Only exact source/target/policy identity preserves approval; similar wording remains a candidate.

- LL-A05 Test fallback cycles, missing fallback targets and valid chains. Example rendering and exported package must identify the same final source locale and branch.

- LL-A06 Publish two locales with one stale message, then resolve it and publish. The blocked attempt selects no partial package, and the successful manifest accounts for every required ID.

- LL-A07 Race translator edits, retry publication after a lost response and terminate during export. Conflicts are explicit and the last complete package remains available.

- LL-A08 Rebuild a locale package from its manifest in an empty workspace. The output digests, review coverage and fallback origins must be identical.

## Delivery milestones and growth

First build typed messages and the independent evaluator. Add source branching, translation revisions and approval invalidation. Then implement fallback decisions, coverage review and package publication. Target 20,000 source messages across 12 fictional locales and three source branches, with a release validation below ten seconds. Optional growth includes additional explicit locale policies and release-specific terminology review, with existing approvals remaining tied to their original rules.
