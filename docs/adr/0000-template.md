# ADR-0000: <short decision title, in the imperative>

- **Status:** Proposed | Accepted | Superseded by ADR-XXXX | Reversed
- **Date:** YYYY-MM-DD
- **Work item:** AB#____
- **Deciders:** <you, and anyone you actually consulted>

## Context

What is the situation that forces a decision? What constraints are real —
time, skill, cost, existing code, a deadline? Write this so that someone
reading it in six months, who was not there, understands the pressure you
were under. That is the whole value of an ADR.

## Decision

What we are doing. One paragraph. Present tense, active voice.

## Alternatives considered

### <Alternative A>
What it was, and the specific reason it lost. "Too complex" is not a reason;
"it needs a second datastore we would have to operate" is.

### <Alternative B>
Same again.

## Consequences

### Accepted costs
The price of this decision. Every real decision has one. If you cannot name a
cost, you have not made a decision — you have expressed a preference.

### What we gain

### What would make us revisit this
The trigger. "If we ever need to support more than one production version" or
"if p99 on that endpoint exceeds 400ms". This is the most useful section in the
document and the one people leave out.

## Outcome — filled in later

Left blank at the time of writing. Come back weeks later and record honestly
whether this worked. An ADR that says "by week 14 this turned out to be the
wrong call, because…" is the single most convincing document in the repository.
Interviewers are not looking for people who made no mistakes.
