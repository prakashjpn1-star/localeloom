# SQLite schema

The [proposed version 1 DDL](schema.sql) defines the core persisted records and final uniqueness guards. The [data design](../docs/data-model.md) describes the application checks that span rows. Validate IDs, revisions, cross-table scope, referenced object ownership and exact domain rules inside the same writer transaction. Quantities stored as SQLite INTEGER must fit signed Int64, with checked intermediate sums. Times are canonical UTC milliseconds.

This is a schema design artefact. Runtime migrations, server access controls and benchmark results remain pending.
