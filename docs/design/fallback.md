# Explicit fallbacks and complete locale release

| Boundary | Contract |
| --- | --- |
| Input | Branch, required messages, locale policies and reviewed fallback edges |
| Output | Complete deterministic catalogue or exact blockers |
| Requirement IDs | LL07, LL08, LL09, LL10 |
| Acceptance | [LL-A05](../acceptance-plan.md#ll-a05), [LL-A03](../acceptance-plan.md#ll-a03), [LL-A06](../acceptance-plan.md#ll-a06), [LL-A07](../acceptance-plan.md#ll-a07), [LL-A08](../acceptance-plan.md#ll-a08) |

```mermaid
flowchart TD
    IN["Branch, required messages, locale policies and reviewed fallback edges"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Build the approved fallback graph from requested locale to source locale for each applicable message/scope"] --> N1
    N1["Resolve each required cell using native approved content first, then its applicable reviewed chain"] --> N2
    N2["Reuse the same resolved origin and terminal policy for preview and export"] --> N3
    N3["Build stable locale/message ordering, hash package files and record coverage"] --> OUT
    OUT["Complete deterministic catalogue or exact blockers"]
```

## Processing

1. Build the approved fallback graph from requested locale to source locale for each applicable message/scope. Reject cycles and missing locale targets. A message-specific edge, when present, overrides its locale default and must be explicitly approved.

2. Resolve each required cell using native approved content first, then its applicable reviewed chain. Stop only at a matching approved terminal target. Record every hop and terminal locale, branch and digests.

3. Reuse the same resolved origin and terminal policy for preview and export. Require a frozen release tuple and reject any invalid, unapproved, stale or missing terminal content.

4. Build stable locale/message ordering, hash package files and record coverage. Recheck the selected inputs before atomic selection; keep the last complete release after interruption.

## Failures and evidence

Expected domain results include FALLBACK_CYCLE, FALLBACK_TARGET_MISSING, RELEASE_BLOCKED. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
