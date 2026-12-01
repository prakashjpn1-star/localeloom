# Typed preview and plural policy

| Boundary | Contract |
| --- | --- |
| Input | One approved or draft tree, locale policy and typed arguments |
| Output | Plain rendered text and selected case trace |
| Requirement IDs | LL02, LL06 |
| Acceptance | [LL-A01](../acceptance-plan.md#ll-a01), [LL-A02](../acceptance-plan.md#ll-a02), [LL-A05](../acceptance-plan.md#ll-a05) |

```mermaid
flowchart TD
    IN["One approved or draft tree, locale policy and typed arguments"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Validate input argument types, with INTEGER parsed exactly from a canonical decimal string"] --> N1
    N1["Walk ordered nodes"] --> N2
    N2["ONE_OTHER means one exactly when count equals 1; ZERO_ONE_OTHER also maps count 0 to zero"] --> N3
    N3["Enforce finite depth, node count and output length"] --> OUT
    OUT["Plain rendered text and selected case trace"]
```

## Processing

1. Validate input argument types, with INTEGER parsed exactly from a canonical decimal string. Use no implicit string-to-integer conversion within the tree.

2. Walk ordered nodes. TEXT appends literal text, VARIABLE appends its formatted value, SELECT matches exact string or other. PLURAL dispatches by recorded policy.

3. ONE_OTHER means one exactly when count equals 1; ZERO_ONE_OTHER also maps count 0 to zero. All remaining integers, including negatives, select other. Record the policy revision and path for each decision.

4. Enforce finite depth, node count and output length. Render with textContent in the browser. A preview never runs markup, interpolation code or translation services.

## Failures and evidence

Expected domain results include ARGUMENT_MISSING, ARGUMENT_TYPE, OUTPUT_LIMIT. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
