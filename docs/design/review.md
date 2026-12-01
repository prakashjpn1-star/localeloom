# Translation approvals and stale-write handling

| Boundary | Contract |
| --- | --- |
| Input | Target revision and expected source, target and policy digests |
| Output | Approval bound to exact reviewed inputs |
| Requirement IDs | LL03, LL05, LL08, LL09 |
| Acceptance | [LL-A03](../acceptance-plan.md#ll-a03), [LL-A04](../acceptance-plan.md#ll-a04), [LL-A06](../acceptance-plan.md#ll-a06), [LL-A07](../acceptance-plan.md#ll-a07) |

```mermaid
flowchart TD
    IN["Target revision and expected source, target and policy digests"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Review complete branches with examples and diagnostics"] --> N1
    N1["In one transaction recheck selected branch and target revisions and the locale-policy digest"] --> N2
    N2["Display history of the same target’s recognisable approvals independently of whether they satisfy the current branch."] --> N3
    N3["Classify release cells as APPROVED, STALE, INVALID, MISSING or explicit FALLBACK"] --> OUT
    OUT["Approval bound to exact reviewed inputs"]
```

## Processing

1. Review complete branches with examples and diagnostics. Approval records reviewer, source digest, target revision/digest and policy ID/revision.

2. In one transaction recheck selected branch and target revisions and the locale-policy digest. Reject stale approvals with the current tuple.

3. Display history of the same target’s recognisable approvals independently of whether they satisfy the current branch.

4. Classify release cells as APPROVED, STALE, INVALID, MISSING or explicit FALLBACK. Keep any approval/fallback reason visible from its matrix cell.

## Failures and evidence

Expected domain results include VERSION_CONFLICT, CONTRACT_INVALID, STALE_APPROVAL. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
