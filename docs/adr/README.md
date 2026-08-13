# Architecture Decision Records

One file per decision. Numbered sequentially, never renumbered, never deleted —
a superseded ADR gets its status changed and a pointer to the one that replaced
it. The history of your thinking is the artifact.

## The rule that matters

**Write it at the moment of deciding, not afterwards.** Reconstructed ADRs read
as fiction because they are: you already know how it turned out, so you write a
tidy justification instead of the messy real trade-off. Written in the moment,
an ADR captures the decision you actually made with the information you actually
had — including the ones you got wrong.

## The ones this plan expects

| ADR | Decision | Week |
|-----|----------|------|
| 0001 | Vertical slices over a layered architecture | 5 |
| 0002 | No repository abstraction over EF Core | 5 |
| 0003 | Readings storage strategy | 5 |
| 0004 | The Monitoring / Maintenance service boundary | 11 |
| 0005 | Monorepo or two repositories | 11 |
| 0006 | Saga orchestration vs choreography | 13 |
| 0007 | Bicep over Terraform | 15 |
| 0008 | One decision you would now reverse | 18 |
