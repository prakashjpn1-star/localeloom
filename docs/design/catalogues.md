# Catalogue import and stable source identity

| Boundary | Contract |
| --- | --- |
| Input | Ordered source messages and typed variable declarations |
| Output | Immutable branch revision or path diagnostics |
| Requirement IDs | LL01, LL04 |
| Acceptance | [LL-A01](../acceptance-plan.md#ll-a01), [LL-A03](../acceptance-plan.md#ll-a03), [LL-A04](../acceptance-plan.md#ll-a04) |

```mermaid
flowchart TD
    IN["Ordered source messages and typed variable declarations"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Validate schema, stable message IDs and a bounded typed tree"] --> N1
    N1["Each SELECT uses explicit exact case keys and other"] --> N2
    N2["Compute a canonical message digest over node kinds, variable declarations, labels of cases and exact text"] --> N3
    N3["Stage imported catalogue bytes, show diagnostics, and select a validated successor revision only after checking the base branch re"] --> OUT
    OUT["Immutable branch revision or path diagnostics"]
```

## Processing

1. Validate schema, stable message IDs and a bounded typed tree. Report duplicates, unknown tags and bad variable references with the exact path.

2. Each SELECT uses explicit exact case keys and other. Each PLURAL names an INTEGER variable and includes the required categories from its policy. Reject duplicate cases before normalisation.

3. Compute a canonical message digest over node kinds, variable declarations, labels of cases and exact text. Exclude the editable display label; keep punctuation, spacing and branch boundaries.

4. Stage imported catalogue bytes, show diagnostics, and select a validated successor revision only after checking the base branch revision.

## Failures and evidence

Expected domain results include DUPLICATE_MESSAGE, INVALID_TREE, MISSING_OTHER. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
