# SolarOps

A distributed solar fleet operations platform. Ingests inverter telemetry,
detects performance anomalies, and dispatches maintenance work orders.

> **Portfolio project.** Built over 20 weeks as a deliberate mid-level → senior
> .NET exercise. All data is synthetic (generated with Bogus) and all external
> data comes from public APIs. No employer data, code, or schemas are involved.

**Stack:** .NET 10 · C# 14 · ASP.NET Core · PostgreSQL + EF Core · MongoDB ·
Redis · RabbitMQ · Aspire · Docker · Kubernetes (AKS) · OpenTelemetry

---

## Why it is built this way

The system answers two questions continuously — *is the fleet performing as it
should*, and *who needs to go fix what*. Those questions have different
characteristics: one is read-heavy, high-volume and eventually consistent; the
other is write-heavy, transactional and needs strong consistency.

That difference, not fashion, is why it splits into two services. The reasoning
is in [`docs/adr/`](docs/adr/) — including at least one decision I would now
reverse.

## Running it

```bash
# Prerequisites: .NET 10 SDK, Docker
git clone <this repo> && cd solarops
dotnet run --project src/SolarOps.AppHost     # Aspire brings up the whole stack
```

Aspire orchestrates the API, PostgreSQL, Redis and Seq. The dashboard URL is
printed on startup.

```bash
dotnet test        # unit + integration; integration tests spin up real
                   # PostgreSQL via Testcontainers, not an in-memory substitute
```

## Repository layout

```
src/     services, vertical slices under Features/
tests/   unit + integration (Testcontainers) + load
deploy/  helm/ and bicep/
docs/    adr/ · postmortems/ · retros/ · perf/ · releases/ · review-log.md
```

## How this repo is worked on

Not incidental — it is half the point of the project.

| | |
|---|---|
| **Branching** | GitHub Flow, short-lived branches (≤2 days), moving toward trunk-based |
| **`main`** | Protected. No direct pushes, no admin bypass. Squash-merge only. |
| **Commits** | [Conventional Commits](https://www.conventionalcommits.org), enforced by a `commit-msg` hook |
| **Pull requests** | Under 200 lines of diff, self-reviewed after 24 hours, template filled including blast radius |
| **Work items** | Every change traces to an Azure Boards item, and forward to the release that shipped it |
| **CI** | Build, test and format check required on every PR — in GitHub Actions and mirrored in Azure Pipelines |
| **Releases** | SemVer tags, changelog generated from commits, written release notes |

See [`SETUP.md`](SETUP.md) for the exact ruleset and branch-policy settings.

## Documentation worth reading first

- [`docs/adr/`](docs/adr/) — why, not what
- [`docs/postmortems/`](docs/postmortems/) — including a deliberate game-day incident
- [`docs/perf/`](docs/perf/) — the N+1 fix and the load-test bottleneck, with numbers
