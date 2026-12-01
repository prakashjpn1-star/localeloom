# Branch comparison and cross-branch reuse

| Boundary | Contract |
| --- | --- |
| Input | Frozen parent and alternative branch revisions |
| Output | Stable-ID diff and attributed reuse candidates |
| Requirement IDs | LL03, LL04, LL05 |
| Acceptance | [LL-A03](../acceptance-plan.md#ll-a03), [LL-A04](../acceptance-plan.md#ll-a04) |

```mermaid
flowchart TD
    IN["Frozen parent and alternative branch revisions"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Join branches by stable message ID, classify new or retired IDs, and compare canonical full digests and structure signatures separ"] --> N1
    N1["Treat changed punctuation as changed source and retain old approvals for the original tuple"] --> N2
    N2["Copy a candidate with provenance of branch, author and source/target/policy references"] --> N3
    N3["A reviewed merge reconciles diverged IDs explicitly and creates a branch revision"] --> OUT
    OUT["Stable-ID diff and attributed reuse candidates"]
```

## Processing

1. Join branches by stable message ID, classify new or retired IDs, and compare canonical full digests and structure signatures separately.

2. Treat changed punctuation as changed source and retain old approvals for the original tuple. A label rename alone preserves identity and source digest.

3. Copy a candidate with provenance of branch, author and source/target/policy references. Preserve approval only for identical source digest, target digest and locale-policy identity.

4. A reviewed merge reconciles diverged IDs explicitly and creates a branch revision. Do not pick a translation using fuzzy label or prose similarity.

## Failures and evidence

Expected domain results include STALE_SOURCE, MERGE_REVIEW_REQUIRED. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
