# Local JSON API

The proposed routes share the /v1 prefix and listen on loopback. Every session resolves a local actor and role on the server.

| Method | Route | Purpose |
| --- | --- | --- |
| POST | /catalogues/preview | Validate source messages and branch base. |
| POST | /branches/{id}/revisions | Select a valid imported or merged revision. |
| GET | /branches/compare | Diff stable message IDs at pinned revisions. |
| POST | /translations | Create a target revision or attributed reuse candidate. |
| POST | /messages/render | Return plain preview text and path trace. |
| POST | /translations/{id}/approve | Record a whole-message approval after checking digests. |
| POST | /releases/{id}/fallbacks | Record reviewed fallback approval and applicable scope. |
| POST | /releases/{id}/validate | Resolve coverage cells and report exact blockers. |
| POST | /releases/{id}/publish | Select a complete deterministic package. |
| GET | /releases/{id}/manifest | Read immutable coverage and origin evidence. |

GET /commands/{command_id} reconciles a pending browser mutation. GET /jobs/{job_id} returns stage, processed and total units, status, source revision and final result reference. POST /jobs/{job_id}/cancel requests cancellation before selection.

Use the [command envelope](../schemas/command.schema.json) for mutations. The service binds its actor and target independently, canonicalises the typed payload and verifies command receipt identity before applying a fresh change. A duplicate ID plus identical digest returns the original outcome. A duplicate ID plus different input returns COMMAND_CONFLICT. Compare expected_revision after acquiring the writer and return VERSION_CONFLICT if it changed.

Use 400 for malformed JSON, 403 for actor/role mismatch, 404 for an absent permitted resource, 409 for state conflict, 422 for domain validation, 413 for a configured size limit and 503 for busy admission. Every error has code, message, relevant IDs, field path if available and current revision when permitted. List reads use a bounded cursor tied to a pinned selected revision.
