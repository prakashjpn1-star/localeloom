# LocaleLoom

Release approved product messages across locales while keeping translations tied to the source text and rules the reviewer actually checked.

A fictional Pune library-kiosk team maintains English and Hindi strings for returning books. Placeholders and plural categories use the project’s recorded policies. The examples contain original, short copy.

```mermaid
flowchart LR
    Desk["Fictional team desks"] --> Input["Versioned input"] --> Review["Domain checks and review"] --> Publish["Immutable selected package"]
```

Begin with the [requirements](docs/requirements.md), [high-level design](docs/high-level-design.md), [component designs](docs/design/README.md), [schemas](schemas/README.md) and [worked examples](examples/README.md). The [documentation guide](docs/README.md) indexes the complete package.

This repository contains design documents and static fixtures. Runtime implementation and measured acceptance evidence are pending. The documents use clear Indian English.

See [requirement traceability](docs/traceability.md), [acceptance evidence status](docs/acceptance-report.md), [offline contracts](docs/engineering-contracts.md) and the [source archive](docs/source/README.md). The [MIT licence](LICENSE) covers the repository material.
