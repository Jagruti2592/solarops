# Week 0 and Week 1 — hour by hour

Your start date is **Wednesday 12 August 2026**, and your shape is Mon–Thu 1.5 hrs, Sat 4 hrs, Sun 2 hrs, Friday off.

That lands awkwardly: starting mid-week gives you a 9-hour stub instead of a 12-hour week. So I've made **Wed 12 – Sun 16 a Week 0 setup sprint**, and Week 1 proper starts **Monday 17 August**.

This is better than compressing, for a concrete reason: you have no .NET SDK, no Docker, and no Azure DevOps account yet. If setup eats into Week 1 you lose the CLR and GC learning, which is the part that actually gets tested. Week 0 absorbs all of it.

**Week 20 then ends Sunday 3 January 2027.** Applications start week 16 — **Monday 30 November** — which puts your interviews across December and January. January is a strong hiring month in enterprise .NET, so that timing is genuinely good rather than a compromise.

---

# WEEK 0 · Wed 12 – Sun 16 Aug · 9 hrs

**Goal: by Sunday night you cannot push to `main`, every requirement is a work item, and the repo builds.** No .NET learning this week. Resist the urge — setup done properly now pays back for nineteen weeks.

### Wednesday 12 Aug — 1.5 hrs · Install everything

- [ ] **0:00–0:40** Install the .NET 10 SDK. Verify: `dotnet --list-sdks` shows a `10.x` line.
- [ ] **0:40–1:00** Install your IDE (Rider, VS 2026, or VS Code + C# Dev Kit). Open it, confirm it sees .NET 10.
- [ ] **1:00–1:20** Install Docker Desktop. Verify: `docker run hello-world`. You don't need it until week 4 — install it while you're already in setup mode.
- [ ] **1:20–1:30** `git config --global user.name` and `user.email`. Install the `gh` CLI if you want the shortcut in SETUP.md.

> Nothing to think about tonight. That's deliberate — day one should be impossible to fail.

### Thursday 13 Aug — 1.5 hrs · Repo and the constraint

- [ ] **0:00–0:15** Unzip the scaffold. Read `README.md` and skim what's in each folder.
- [ ] **0:15–0:25** Edit `.github/CODEOWNERS` — replace `@YOUR-GITHUB-USERNAME`.
- [ ] **0:25–0:40** `git init -b main`, set `core.hooksPath`, first commit, `gh repo create solarops --public --source=. --push`.
- [ ] **0:40–1:10** Apply the ruleset — SETUP.md §2. Work through the table row by row. **Leave the bypass list empty.**
- [ ] **1:10–1:20** Turn on secret scanning, push protection, Dependabot. Set squash-merge-only.
- [ ] **1:20–1:30** Run the verification in SETUP.md §5. Specifically: try `git push origin main` and watch it get rejected. Try `git commit -m "wip"` and watch the hook stop you.

> That rejection is the moment the plan becomes real. You'll be annoyed by it in week 3. The annoyance is the training.

### Friday 14 Aug — off

Deliberate. A plan with no rest doesn't survive to week 20.

### Saturday 15 Aug — 4 hrs · Bootstrap, Boards, and the audit

- [ ] **0:00–0:30** Run `bash bootstrap.sh` (or `.\bootstrap.ps1`). It creates the solution and projects with the real CLI and then builds. **If `dotnet build` fails, stop and fix it now** — a broken baseline poisons everything after.
- [ ] **0:30–0:45** Commit the scaffold. Push it as your *second* PR, through the full gate. Practise the flow while the stakes are zero.
- [ ] **0:45–1:30** Create the Azure DevOps project, connect the GitHub repo, set the process to Agile (SETUP.md §3).
- [ ] **1:30–2:30** Build the backlog from `docs/BACKLOG.md`. 92 work items. Tedious; do it anyway. This is what makes traceability possible later.
- [ ] **2:30–4:00** **The audit.** Open the tracker HTML and set your honest tier on all 225 nodes.

> The audit is the most uncomfortable 90 minutes of the whole plan and the most useful. Two rules: mark what's true today, not what you could revise in an afternoon; and when you hesitate between two tiers, pick the lower one. Then hit **Save progress** and keep that JSON — it's your January before-and-after.

### Sunday 16 Aug — 2 hrs · Calendar, partner, and reading

- [ ] **0:00–0:20** Import `solarops-20-weeks.ics` into your calendar. Twenty weeks of blocks, all four phase gates, and the week-16 "start applying" marker. Adjust the times if 7pm doesn't suit — but **block them**; this is the single action most correlated with finishing.
- [ ] **0:20–1:00** Post the PR-swap partner ask (SETUP.md §6). LinkedIn, .NET Discord, r/dotnet, ex-colleague — whichever you'll actually do. Send at least three messages tonight.
- [ ] **1:00–2:00** Read **section 1 of the workflow playbook** (the solo-work gap) and **section 0 of the capstone spec** (including the IP caveat — decide now whether you're using solar or the EV-charging alternate, because it's awkward to switch in week 5).

**Week 0 done when:** `git push origin main` fails, the solution builds, 92 work items exist, the audit is saved, the calendar is blocked, and three partner messages are out.

---

# WEEK 1 · Mon 17 – Sun 23 Aug · 12 hrs

**Title:** Runtime truth and a hard look in the mirror
**Split:** Learn 3.5 / Build 4.5 / Process 2 / Articulate 2

The whole week points at one sentence you have to be able to say out loud, unaided, by Sunday:

> *"When I allocate a class, this happens; when I allocate a struct, this happens instead; and a `Span<T>` can't be a field on a class because…"*

That's not trivia. "Walk me through what the GC actually does when my code allocates" is a standard senior opener, and most mid-level candidates give a vague answer about "it cleans up memory". You're going to give a specific one.

### Monday 17 Aug — 1.5 hrs · .NET 10 and C# 14

- [ ] **0:00–1:00** Read *Announcing .NET 10* and *Introducing C# 14*. Focus on extension members, the `field` keyword, and null-conditional assignment.
- [ ] **1:00–1:30** Write throwaway code using all three. Not reading — typing. Commit it to a `spike/` branch; spikes are legitimate work.

> Also learn this fact properly, because it's a live question in every .NET shop: **.NET 10 is the current LTS (Nov 2025 → Nov 2028), and both .NET 8 and .NET 9 reach end of support in November 2026** — three months from now. "What's your plan for the .NET 8 services?" is something you can now have a real answer to.

### Tuesday 18 Aug — 1.5 hrs · The managed heap

- [ ] **0:00–1:00** Microsoft Learn: *Fundamentals of garbage collection*. Generations 0/1/2, why generational collection works, the Large Object Heap and the 85,000-byte threshold, what actually triggers a collection.
- [ ] **1:00–1:30** Write it out from memory in `docs/notes/gc.md`. Closed tabs. Then reopen and mark what you got wrong — the marking is where the learning is.

### Wednesday 19 Aug — 1.5 hrs · Value vs reference, for real

- [ ] **0:00–0:50** Value vs reference semantics, stack vs heap (including why "structs live on the stack" is a useful lie), boxing and what it costs, when a struct is genuinely the right call.
- [ ] **0:50–1:30** Prove it. Write a tiny benchmark loop: a class in a tight loop vs a struct, and one that boxes 10 million times. Watch allocations with `dotnet-counters` if you've got it, or just time it. **A measured number you produced yourself is worth ten articles.**

### Thursday 20 Aug — 1.5 hrs · Span and Memory

- [ ] **0:00–0:50** `Span<T>` and `Memory<T>`: what problem they solve, `stackalloc`, and precisely why `Span<T>` is a `ref struct` that cannot be a class field, captured in a lambda, or used across an `await`.
- [ ] **0:50–1:30** Rewrite a small string-parsing method to be allocation-free with `Span<char>`. Small, ugly, working. Commit it.

### Friday 21 Aug — off

### Saturday 22 Aug — 4 hrs · The build block

- [ ] **0:00–0:30** Review the week's spike commits. Squash the mess with `git rebase -i` — **that's recovery drill 8**, done for real rather than practised.
- [ ] **0:30–2:00** **Drills 1–5** from playbook §12, on a throwaway repo. Wrong-branch commit, revert a pushed commit, reflog after a bad rebase, cherry-pick, and `git bisect` — including `git bisect run dotnet test`. Do each twice: once reading, once from memory.
- [ ] **2:00–3:30** Turn the week's spikes into your first *real* feature work: an empty `Site` aggregate with one enforced invariant (capacity can't be negative) and one unit test that proves the constructor rejects it. This is R1.1's first commit.
- [ ] **3:30–4:00** Open the PR. Fill in the template properly — including **Risk & rollout**, even though the risk is nil. Then **stop**. Don't review it. That's tomorrow's job.

### Sunday 23 Aug — 2 hrs · Self-review, articulate, close out

- [ ] **0:00–0:30** **The 24-hour self-review.** Open yesterday's PR in the browser — the web diff, not your editor. Review it as a stranger, in playbook order: description, file list, tests, then code. Label every comment `blocking` / `should-fix` / `nit` / `question`. Leave them publicly. Then address them and merge.
- [ ] **0:30–1:00** Record yourself, out loud, for three minutes: what the GC does on allocation, class vs struct, why `Span<T>` is stack-bound. Then listen back. It will be worse than you expect. That gap is exactly what the Articulate block exists to close.
- [ ] **1:00–1:30** Update the tracker. Honestly. Then log the week's peer review (or the OSS review) in `docs/review-log.md`.
- [ ] **1:30–2:00** Write the week-1 stand-up log — three bullets, did/doing/blocked — and skim week 2 so Monday starts without a decision.

**Week 1 done when:** you can give that three-minute explanation unaided, drills 1–5 are muscle memory, and one aggregate with one enforced invariant is merged to `main` through a reviewed PR.

---

## The three ways week 1 goes wrong

**You skip the audit** because it's uncomfortable. Then you have no baseline, and in January you won't be able to see how far you moved — which is both demoralising and a wasted interview story.

**You start learning before the constraint exists.** Setting up branch protection in week 3 instead of week 0 means two weeks of habits you'll have to unlearn. Do the boring part first.

**You put off the PR-swap partner** because it's a social ask rather than a technical one. It's the item with the longest lead time and the highest value — start it in Week 0 even if nobody replies until week 3.

---

## One honest note about pace

Twelve hours is a real commitment on top of a job. Some weeks you'll hit eight. That's fine and expected — week 20 exists as buffer precisely because weeks 1–19 slip.

What kills this kind of plan isn't losing a week. It's losing a week and deciding the plan is therefore dead. If you miss Tuesday, don't try to reclaim it — just start again Wednesday. The tracker will still show 20 weeks of movement in January either way.
