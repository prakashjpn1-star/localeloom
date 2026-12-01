# Worked examples

These fictional inputs and hand-derived outcomes show how the proposed contracts work. Acceptance evidence remains pending.

| Example | Schema | Meaning |
| --- | --- | --- |
| [library-source-catalogue](library-source-catalogue.json) | [catalogue](../schemas/catalogue.schema.json) | Original English kiosk copy at one frozen branch revision. |
| [library-hindi-target](library-hindi-target.json) | [translation](../schemas/translation.schema.json) | The extra zero branch inherits the source other branch’s count-variable contract. Policies are explicitly fictional. |
| [library-preview-expected](library-preview-expected.json) | [preview-expectation](../schemas/preview-expectation.schema.json) | Hand-derived preview at count 2, using the target policy and a single count occurrence. |
| [library-approved-fallback-plan](library-approved-fallback-plan.json) | [release-selection](../schemas/release-selection.schema.json) | Release intent only. The service still verifies the referenced decision and approved terminal target before resolving the third locale. |
