# Race approval with source revision change

```mermaid
sequenceDiagram
    actor E as Source editor
    actor R as Translator reviewer
    participant W as SQLite writer
    E->>W: Select source revision with changed punctuation
    W-->>E: New source digest selected
    R->>W: Approve target pinned to the previous digest
    W->>W: Compare current source target and policy tuple
    W-->>R: STALE_APPROVAL with current source revision
    Note over W: The prior approved package remains reproducible
```

If approval commits first, it remains valid historical evidence for the earlier source digest. The changed branch still requires a new approval before release.

The diagram shows one controlled commit order. The implementation acceptance plan must check both orders and process interruption on either side of commit.
