# Browser and operations

A fictional Pune library-kiosk team maintains English and Hindi strings for returning books. Placeholders and plural categories use the project’s recorded policies. The examples contain original, short copy.

## Complete walkthrough

Provide source comparison, a full-message translation editor, branch preview, reviewer queue, locale coverage matrix and release checklist. Plain imported text is rendered as text. Reviewers can provide sample variable values and inspect all cases without executing embedded code. A release coordinator should see the difference between translated, reviewed, stale and deliberately approved fallback content.

The Pune library-kiosk message books_due uses count. In the Hindi example, count 1 renders “1 किताब बाकी है।” and count 2 renders “2 किताबें बाकी हैं।” Both source and target carry count once in each branch. A punctuation change in the selected English source creates a new source digest, so that older Hindi approval moves into history until reviewed again.

Use clearly labelled tables and accessible keyboard controls. Every reported total opens its input rows and decisions. Distinguish pending, stale, blocked and accepted state. A reload looks up the stored command receipt before permitting a replacement action. Display Indian context naturally while leaving stored identifiers, exact quantities and UTC canonical forms unchanged.

## Failure and recovery walkthrough

Approve a target, change source punctuation in a competing editor window, then attempt publish. A stale review appears as a blocker. Review the new source, retry publish with the same command ID after discarding the response, and terminate during staging. Reopening the earlier selected release still shows a complete package and the exact origin of each message.

```mermaid
stateDiagram-v2
    [*] --> QUEUED
    QUEUED --> RUNNING
    RUNNING --> VALIDATING
    VALIDATING --> COMPLETE: verified selection
    VALIDATING --> FAILED: blocker or digest mismatch
    RUNNING --> CANCELLED: safe cancellation
    RUNNING --> FAILED: interruption or limit
```

## Offline operation

Use one local process and plain local assets. Inventory installed Python and SQLite on the target Linux machine before implementation. Keep expensive work outside write transactions. Default at most two workers and 1 GiB peak RSS. Limit admission and bound import size, tree or record expansion and output. Report a limit rather than a partial published result.

Build exports under job-specific staging, calculate SHA-256, flush files, and verify all digests before selection. A database transaction references complete immutable bytes and records command receipt and audit. After restart discard orphan staging only after checking the selected manifest and current worker ownership. Never repair a missing selected file by guessing its content.

Use the SQLite backup API for a consistent database snapshot and pin referenced files during copying. Restore into an empty directory, verify schema, foreign keys, digests and domain invariants, then admit writes. Record filesystem and durability assumptions. Test process interruption at controlled boundaries.

Record actual machine, interpreter, fixture size, five measured runs, median, slowest run and peak RSS. Preserve failing fixtures and seeds. No runtime or launch command is delivered with this design baseline.
