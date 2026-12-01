-- Proposed LocaleLoom v1 SQLite structure.
PRAGMA foreign_keys = ON;

CREATE TABLE locale_policy (
    policy_revision_id TEXT PRIMARY KEY,
    locale_id TEXT NOT NULL,
    plural_rule TEXT NOT NULL CHECK (plural_rule IN ('ONE_OTHER','ZERO_ONE_OTHER')),
    policy_sha256 TEXT NOT NULL
);
CREATE TABLE branch (
    branch_id TEXT PRIMARY KEY,
    display_label TEXT NOT NULL,
    revision INTEGER NOT NULL CHECK (revision > 0)
);
CREATE TABLE catalogue_revision (
    catalogue_revision_id TEXT PRIMARY KEY,
    branch_id TEXT NOT NULL REFERENCES branch,
    predecessor_id TEXT REFERENCES catalogue_revision,
    merge_parent_id TEXT REFERENCES catalogue_revision,
    canonical_sha256 TEXT NOT NULL
);
CREATE TABLE branch_selection (
    branch_id TEXT PRIMARY KEY REFERENCES branch,
    catalogue_revision_id TEXT NOT NULL REFERENCES catalogue_revision
);
CREATE TABLE source_message (
    catalogue_revision_id TEXT NOT NULL REFERENCES catalogue_revision,
    message_id TEXT NOT NULL,
    display_label TEXT NOT NULL,
    source_tree_json TEXT NOT NULL,
    source_sha256 TEXT NOT NULL,
    structure_sha256 TEXT NOT NULL,
    PRIMARY KEY(catalogue_revision_id, message_id)
);
CREATE TABLE target_revision (
    target_revision_id TEXT PRIMARY KEY,
    catalogue_revision_id TEXT NOT NULL,
    message_id TEXT NOT NULL,
    policy_revision_id TEXT NOT NULL REFERENCES locale_policy,
    translator_id TEXT NOT NULL,
    reused_from_id TEXT REFERENCES target_revision,
    target_tree_json TEXT NOT NULL,
    target_sha256 TEXT NOT NULL,
    FOREIGN KEY(catalogue_revision_id, message_id) REFERENCES source_message
);
CREATE TABLE review (
    review_id TEXT PRIMARY KEY,
    target_revision_id TEXT NOT NULL REFERENCES target_revision,
    source_sha256 TEXT NOT NULL,
    target_sha256 TEXT NOT NULL,
    policy_sha256 TEXT NOT NULL,
    reviewer_id TEXT NOT NULL,
    decision TEXT NOT NULL CHECK (decision IN ('APPROVED','RETURNED'))
);
CREATE TABLE release_revision (
    release_revision_id TEXT PRIMARY KEY,
    catalogue_revision_id TEXT NOT NULL REFERENCES catalogue_revision,
    selection_json TEXT NOT NULL,
    revision INTEGER NOT NULL CHECK (revision > 0)
);
CREATE TABLE fallback_decision (
    fallback_id TEXT PRIMARY KEY,
    release_revision_id TEXT NOT NULL REFERENCES release_revision,
    requested_locale_id TEXT NOT NULL,
    source_locale_id TEXT NOT NULL,
    message_scope TEXT NOT NULL,
    approver_id TEXT NOT NULL,
    reason TEXT NOT NULL,
    CHECK (requested_locale_id <> source_locale_id),
    UNIQUE(release_revision_id, requested_locale_id, message_scope)
);
CREATE TABLE coverage_cell (
    release_revision_id TEXT NOT NULL REFERENCES release_revision,
    requested_locale_id TEXT NOT NULL,
    message_id TEXT NOT NULL,
    terminal_locale_id TEXT NOT NULL,
    target_revision_id TEXT NOT NULL REFERENCES target_revision,
    review_id TEXT NOT NULL REFERENCES review,
    hops_json TEXT NOT NULL,
    PRIMARY KEY(release_revision_id, requested_locale_id, message_id)
);
CREATE TABLE locale_package (
    release_revision_id TEXT PRIMARY KEY REFERENCES release_revision,
    manifest_sha256 TEXT NOT NULL
);
CREATE TABLE command_receipt (
    command_id TEXT PRIMARY KEY,
    actor_id TEXT NOT NULL,
    payload_sha256 TEXT NOT NULL,
    accepted_revision INTEGER NOT NULL,
    outcome_json TEXT NOT NULL
);
CREATE TABLE audit_event (
    sequence INTEGER PRIMARY KEY,
    command_id TEXT NOT NULL REFERENCES command_receipt,
    event_kind TEXT NOT NULL,
    event_json TEXT NOT NULL
);
PRAGMA user_version = 1;
