# High-level design

Release approved product messages across locales while keeping translations tied to the source text and rules the reviewer actually checked.

```mermaid
flowchart TB
    Browser["Browser windows"] --> Application["Application operations"]
    Headless["Headless check interface"] --> Application
    Application --> Domain["LocaleLoom domain"]
    Domain --> DB[("SQLite revisions and receipts")]
    Domain --> Job["Bounded calculation and export"]
    Job --> Files["Immutable packages and digests"]
    Oracle["Independent checker"] --> Files
```

Use one authoritative writer queue and short SQLite write transactions. Long work reads pinned revisions outside the writer. Selection rechecks its base under the write lock. The browser displays workflow state and blockers using the same service as the headless harness.

```mermaid
flowchart LR
    C0["Catalogue import and stable source identity"] --> C1
    C1["Branch comparison and cross-branch reuse"] --> C2
    C2["Case path and variable validation"] --> C3
    C3["Typed preview and plural policy"] --> C4
    C4["Translation approvals and stale-write handling"] --> C5
    C5["Explicit fallbacks and complete locale release"]
```

| Component | Consumes | Produces |
| --- | --- | --- |
| [Catalogue import and stable source identity](design/catalogues.md) | Ordered source messages and typed variable declarations | Immutable branch revision or path diagnostics |
| [Branch comparison and cross-branch reuse](design/branches.md) | Frozen parent and alternative branch revisions | Stable-ID diff and attributed reuse candidates |
| [Case path and variable validation](design/contract.md) | Source and target trees plus frozen locale policy | Whole-message structural diagnostic list |
| [Typed preview and plural policy](design/render.md) | One approved or draft tree, locale policy and typed arguments | Plain rendered text and selected case trace |
| [Translation approvals and stale-write handling](design/review.md) | Target revision and expected source, target and policy digests | Approval bound to exact reviewed inputs |
| [Explicit fallbacks and complete locale release](design/fallback.md) | Branch, required messages, locale policies and reviewed fallback edges | Complete deterministic catalogue or exact blockers |

```mermaid
sequenceDiagram
    participant U as One local desk
    participant A as Application operation
    participant D as SQLite writer
    U->>A: Command ID and expected revision
    A->>D: Begin write and inspect stored receipt
    alt Matching command already accepted
        D-->>U: Return original outcome
    else New valid command
        A->>D: Recheck role revisions and domain predicates
        A->>D: Write domain state event and receipt
        A->>D: Commit
        D-->>U: Accepted revision and recorded sequence
    end
```

A catalogue revision moves STAGED → VALIDATED → SELECTED. Translation candidates move DRAFT → IN_REVIEW → APPROVED, and become STALE under a changed identity tuple. Release selections move DRAFT → VALIDATING → BLOCKED or COMPLETE → PUBLISHED.

Pins give each pure domain calculation an immutable input. Reviewer decisions apply to exactly those inputs, so a later edit requires a new review or an explicit impact item.
