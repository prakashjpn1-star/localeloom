# Logical data model

```mermaid
erDiagram
    BRANCH ||--o{ CATALOGUE_REVISION : selects
    CATALOGUE_REVISION ||--o{ SOURCE_MESSAGE : includes
    SOURCE_MESSAGE ||--o{ TARGET_REVISION : informs
    LOCALE_POLICY ||--o{ TARGET_REVISION : validates
    TARGET_REVISION ||--o{ REVIEW : receives
    RELEASE ||--o{ FALLBACK_DECISION : approves
    RELEASE ||--o{ COVERAGE_CELL : resolves
    REVIEW ||--o{ COVERAGE_CELL : supports
    RELEASE ||--|| PACKAGE : publishes
```

| Record | Key or constraint | Invariant |
| --- | --- | --- |
| source_message | PRIMARY KEY(catalogue_revision_id, message_id) | Stable ID separate from exact message digest and structure signature. |
| target_revision | UNIQUE(source_message_id, locale_id, target_revision_number) | Freeze source digest, tree bytes and locale-policy version. |
| review | UNIQUE(target_revision_id, source_digest, target_digest, policy_digest, reviewer_id) | Material changes create a new tuple. |
| fallback_decision | UNIQUE(release_revision_id, locale_id, message_scope) | Explicit source locale, applicable scope, approver and reason. |
| coverage_cell | PRIMARY KEY(release_revision_id, locale_id, message_id) | Store reviewed hop transcript and terminal digests. |
| package | UNIQUE(release_revision_id) | Immutable reproducible files and manifest. |

Shared tables hold a versioned workspace, selected manifest, actor roles, commands, immutable events and staging jobs. command_id is unique; store canonical command digest, actor, action, target, expected revision, result and commit sequence. Each audit event refers to its command receipt. Save the receipt and write effects in one transaction.

Commands and stored reports use stable ASCII IDs and canonical decimal strings for wide integer values. UTC instants are milliseconds. CSV/JSON import adapters validate types before calling the same commands. The domain additionally validates cross-record constraints that the JSON Schema cannot decide.

SQLite runs with foreign keys enabled per connection, WAL, a bounded busy timeout and synchronous FULL in the reference setup. Migration selects a recognised schema version; an unknown version blocks writes. Keep immutable revisions insert-only through the command service. Digest-addressed files are staged and verified before a transaction selects their manifest.
