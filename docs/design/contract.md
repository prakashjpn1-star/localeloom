# Case path and variable validation

| Boundary | Contract |
| --- | --- |
| Input | Source and target trees plus frozen locale policy |
| Output | Whole-message structural diagnostic list |
| Requirement IDs | LL01, LL02, LL03 |
| Acceptance | [LL-A01](../acceptance-plan.md#ll-a01), [LL-A02](../acceptance-plan.md#ll-a02), [LL-A03](../acceptance-plan.md#ll-a03) |

```mermaid
flowchart TD
    IN["Source and target trees plus frozen locale policy"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Compare SELECT and PLURAL structure by stable control-node IDs, control variable and types at corresponding case paths"] --> N1
    N1["Expand each target-required locale-only plural case against the source other branch contract"] --> N2
    N2["At every paired branch compare variable ID/type multisets for that branch"] --> N3
    N3["Check an entire target revision before approval"] --> OUT
    OUT["Whole-message structural diagnostic list"]
```

## Processing

1. Compare SELECT and PLURAL structure by stable control-node IDs, control variable and types at corresponding case paths. Compare exact SELECT keys and source-required categories.

2. Expand each target-required locale-only plural case against the source other branch contract. Preserve nested control structure and control occurrences. Reject missing or duplicate branches.

3. At every paired branch compare variable ID/type multisets for that branch. Allow reordering of prose and placeholders within the branch. Do not allow occurrence count to move across branches.

4. Check an entire target revision before approval. Include path such as copies/zero and expected versus actual variable counts in every diagnostic.

## Failures and evidence

Expected domain results include CASE_MISSING, CONTROL_CHANGED, VARIABLE_COUNT. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
