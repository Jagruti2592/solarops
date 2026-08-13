# Backlog — every requirement as a work item

Import `backlog-azure-boards.csv` via **Boards → Backlogs → ⋯ → Import Work Items**, then drag Features under Epics and Stories under Features. Azure DevOps CSV import does not carry hierarchy, so the parenting is manual — about 15 minutes with the backlog view's drag handles.

**5 epics · 18 features · 69 stories = 92 work items.**

The `R` numbers are technical requirements from the capstone spec; the `P` numbers are process requirements. Both matter, and the P items are the half most people skip.


## Phase 1 — Build the monolith properly


## Phase 2 — Production concerns


## Phase 3 — Distributed systems


## Phase 4 — Senior polish and conversion


## Process & workflow


### Sites & inverters domain


### Telemetry ingest


### Fleet queries


### Data layer & EF Core


### Architecture & testing

- [ ] **wk 3** — R1.1 Site CRUD with invariants enforced in the aggregate
- [ ] **wk 3** — R1.2 Inverter management with capacity validation
- [ ] **wk 3** — R1.3 Idempotent telemetry batch ingest (up to 1000 readings)
- [ ] **wk 4** — R1.4 Fleet summary endpoint — build as N+1, then fix and document
- [ ] **wk 3** — R1.5 Cursor-paginated, filterable readings query
- [ ] **wk 4** — R1.6 Anomaly detection domain service raising AnomalyDetected
- [ ] **wk 4** — R1.7 Optimistic concurrency on Site using PostgreSQL xmin
- [ ] **wk 5** — Refactor to vertical slices
- [ ] **wk 5** — Extract Site aggregate with enforced invariants and domain events
- [ ] **wk 5** — ADR-001 vertical slices over layered
- [ ] **wk 5** — ADR-002 no repository over EF Core
- [ ] **wk 5** — ADR-003 readings storage strategy
- [ ] **wk 6** — Domain unit test suite (xUnit)
- [ ] **wk 6** — Integration tests against real PostgreSQL via Testcontainers
- [ ] **wk 6** — One slice built strictly test-first

### Security & identity


### Containers & orchestration


### Caching & resilience


### Observability

- [ ] **wk 7** — R2.1 Three-role authorization incl. resource-based handler for SiteOwner
- [ ] **wk 7** — R2.2 Entra ID with auth-code+PKCE and client-credentials flows
- [ ] **wk 7** — R2.3 Secrets out of source — Secret Manager then Key Vault
- [ ] **wk 8** — R2.4 Multi-stage Dockerfile, non-root, then Aspire AppHost
- [ ] **wk 9** — R2.5 HybridCache + Redis on fleet summary with measured latency delta
- [ ] **wk 9** — R2.6 Polly resilience pipeline on the weather API dependency
- [ ] **wk 9** — R2.7 Refit typed weather client
- [ ] **wk 10** — R2.8 Serilog + Seq + full OpenTelemetry + Grafana RED dashboard

### Service decomposition


### Messaging & delivery guarantees


### Kubernetes & delivery

- [ ] **wk 11** — R3.1 Extract Maintenance service with its own database
- [ ] **wk 11** — R3.2 gRPC contract between Monitoring and Maintenance
- [ ] **wk 12** — R3.3 RabbitMQ event flow with transactional outbox
- [ ] **wk 12** — R3.3b Idempotent consumer with dedupe store + DLQ handling
- [ ] **wk 13** — R3.4 Dispatch saga with compensating actions at every step
- [ ] **wk 13** — R3.5 Move raw readings to MongoDB (justified in an ADR)
- [ ] **wk 13** — R3.6 Nightly performance-ratio BackgroundService with graceful shutdown
- [ ] **wk 13** — R3.7 SignalR live anomaly feed with reconnect backfill
- [ ] **wk 13** — R3.8 Trace context propagated across RabbitMQ
- [ ] **wk 14** — R3.9 Deploy both services to AKS via Helm with correct probes
- [ ] **wk 14** — R3.10 YARP gateway with rate limiting on ingest
- [ ] **wk 15** — R3.11 GitHub Actions pipeline to AKS with OIDC and approval gate
- [ ] **wk 15** — R3.12 Bicep for AKS, ACR, PostgreSQL, Redis, Key Vault
- [ ] **wk 11** — ADR-004 the service boundary
- [ ] **wk 11** — ADR-005 monorepo or two repositories
- [ ] **wk 13** — ADR-006 saga orchestration vs choreography

### Performance


### AI integration


### Interview conversion

- [ ] **wk 16** — R4.1 Load-test ingest, find and fix the real bottleneck, record numbers
- [ ] **wk 16** — R4.2 BenchmarkDotNet on the hot path
- [ ] **wk 17** — R4.3 Semantic search over maintenance history (Extensions.AI + pgvector)
- [ ] **wk 18** — R4.4 Architecture doc, full ADR set, README a stranger understands
- [ ] **wk 18** — R4.5 Keep the demo URL live through the interview process
- [ ] **wk 18** — Six system designs, 40 min each, recorded
- [ ] **wk 19** — Ten STAR stories written from weeks 1-17
- [ ] **wk 19** — Resume and LinkedIn rewritten around outcomes
- [ ] **wk 19** — Three mock interviews
- [ ] **wk 20** — Apply to 20-30 targeted roles

### Repo & policy setup


### PR discipline


### Release & incident

- [ ] **wk 0** — P1.1 Protect main — GitHub ruleset and ADO branch policies
- [ ] **wk 0** — P1.2 Work item per requirement in Azure Boards
- [ ] **wk 1** — P1.3 Branch naming, Conventional Commits, work item linking
- [ ] **wk 3** — P1.4 CI on every PR as a required check, in both platforms
- [ ] **wk 2** — P1.5 Every PR under 200 lines with a 24-hour labelled self-review
- [ ] **wk 1** — P1.6 PR template filled in every time incl. Risk & rollout
- [ ] **wk 1** — P1.7 Weekly peer PR swap, logged
- [ ] **wk 6** — P1.8 Tag v0.1.0 with changelog and written release notes
- [ ] **wk 7** — P2.1 Secret scanning, push protection, CODEOWNERS
- [ ] **wk 8** — P2.2 CI builds and pushes a container image
- [ ] **wk 10** — P2.3 Environment approval gates in both platforms
- [ ] **wk 9** — P2.4 First feature flag with owner and removal date
- [ ] **wk 10** — P2.5 Tag v1.0.0
- [ ] **wk 8** — P2.6 All 15 git recovery drills complete
- [ ] **wk 14** — P3.17 Rollback drill — kubectl rollout undo and revert-PR
- [ ] **wk 15** — P3.18 Deliberate production incident + blameless postmortem
- [ ] **wk 13** — P3.19 Four written retros and a review-log re-read
- [ ] **wk 16** — P4.1 Performance PRs must carry before/after numbers
- [ ] **wk 20** — P4.3 Hotfix drill against a 60-minute clock
- [ ] **wk 20** — P4.4 Final release tag and clean ADR set
