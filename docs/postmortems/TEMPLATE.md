# Postmortem — <what broke>, <date>

**Severity:** Sev1 | Sev2 | Sev3
**Duration:** HH:MM from first symptom to resolution
**Author:** <you>
**Deliberate game day?** yes / no

> Be honest if you caused it on purpose. Running a game day is itself a senior
> practice, and saying so demonstrates more than an accidental outage would.

## Summary
<!-- Two sentences. What broke, for how long, for whom. -->

## Impact
<!-- QUANTIFIED. Requests failed, users affected, data at risk, revenue if known.
     Vague impact produces vague prioritisation of the fixes. -->

## Timeline (all times UTC)

| Time | What happened |
|------|---------------|
| 00:00 | Change deployed / trigger occurred |
| 00:00 | First symptom |
| 00:00 | **Detected** — how? Alert, dashboard, or a human noticing? |
| 00:00 | Mitigation started |
| 00:00 | Mitigated — users OK |
| 00:00 | Root cause understood |
| 00:00 | Resolved |

> The gap between *first symptom* and *detected* is usually the single most
> actionable finding in the whole document. Do not smooth over it.

## Contributing factors
<!-- PLURAL and SYSTEMIC. Not "a developer forgot a null check" but:
     - the contract did not document that the field was optional, AND
     - no test covered the empty case, AND
     - the review checklist did not prompt for boundary conditions, AND
     - the alert threshold was set too high to catch a partial failure.
     If your analysis terminates at "a person made a mistake", push one level
     further. People making mistakes is a constant, not a cause. -->

## What went well
<!-- Genuinely fill this in. The alert that did fire, the runbook that worked,
     the rollback that was fast. Otherwise postmortems become punishment and
     people stop writing honest ones — including you, alone, in five weeks. -->

## Action items

| Action | Owner | Due | Status |
|--------|-------|-----|--------|
| | | | |

> An action item without a named owner and a date is a wish.

## What I would do differently
<!-- Your own conduct in the incident, not just the system's. This is the part
     an interviewer is most interested in. -->
