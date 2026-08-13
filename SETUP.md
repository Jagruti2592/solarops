# SETUP — the exact settings, so week 1 is application not research

Everything here is a one-time action. Budget **4 hours total**, spread across Wed 12 – Sun 16 Aug per the day-by-day.

---

## 1. Install the toolchain

You told me only your GitHub account is ready, so all of this is new.

| What | Where | Notes |
|---|---|---|
| **.NET 10 SDK** | dotnet.microsoft.com/download | The LTS. Verify with `dotnet --list-sdks` — you want a `10.x` line. |
| **IDE** | Visual Studio 2026, Rider, or VS Code + C# Dev Kit | Any is fine. VS Code is lightest; Rider has the best debugger; VS 2026 has the deepest .NET integration. |
| **Docker Desktop** | docker.com | Not needed until week 4 (Testcontainers) but install it now while you're in setup mode. Confirm with `docker run hello-world`. |
| **Git** | git-scm.com | Set `git config --global user.name` and `user.email` now. Wrong author on early commits is drill 11 and avoidable. |
| **gh CLI** | cli.github.com | Optional but it makes the ruleset step below one command instead of twelve clicks. |
| **Azure DevOps** | dev.azure.com | Free tier. Sign in with any Microsoft account. |

If `global.json` (pinned to `10.0.100`) complains that your SDK doesn't match, run `dotnet new globaljson --force` from the repo root to regenerate it against what you actually installed.

---

## 2. Create the GitHub repo and protect `main`

This is the highest-value setup action in the whole plan. It converts discipline into a constraint — and a constraint doesn't need willpower.

```bash
# from the scaffold folder, once you've unzipped it
git init -b main
git config core.hooksPath .githooks
chmod +x .githooks/commit-msg          # macOS/Linux; skip on Windows

# edit .github/CODEOWNERS first — replace @YOUR-GITHUB-USERNAME
git add -A
git commit -m "chore: scaffold repo conventions and CI"

gh repo create solarops --public --source=. --push
```

### The ruleset

**Settings → Rules → Rulesets → New branch ruleset.** Name it `main protection`, target `main`, enforcement **Active**.

| Setting | Value | Why |
|---|---|---|
| Restrict deletions | ✅ | Obvious once, catastrophic once. |
| Require linear history | ✅ | With squash-merge, `main` becomes one commit per reviewed change. Makes `git bisect` meaningful. |
| Require a pull request before merging | ✅ | The whole point. |
| → Required approvals | **1** | You'll approve your own after the 24-hour self-review. In a team this would be someone else. |
| → Dismiss stale approvals on push | ✅ | Otherwise an approval can cover code nobody read. |
| → Require review from Code Owners | ✅ | Makes CODEOWNERS real rather than decorative. |
| → Require conversation resolution | ✅ | Stops review feedback being silently ignored — including your own. |
| Require status checks to pass | ✅ | Add `Build & test` and `Format check` after your first CI run creates them (week 3). Set the rule now regardless. |
| Block force pushes | ✅ | |
| **Bypass list** | **empty** | ← The one that matters. Do **not** add yourself as a bypass actor. If you can bypass it, it isn't a constraint. |

Then **Settings → General → Pull Requests**: enable **Allow squash merging** only, disable merge commits and rebase merging, and set the squash commit message to *"Pull request title and description"*.

### Security, while you're here

**Settings → Code security**: enable **secret scanning**, **push protection**, and **Dependabot alerts**. Push protection is what stops drill 6 from ever happening to you.

---

## 3. Create the Azure DevOps project and mirror the policy

You're running hybrid — Boards in Azure DevOps, repo and CI in GitHub — which is what Microsoft itself now recommends and what a lot of .NET shops actually run.

1. **dev.azure.com** → New project → `SolarOps`, Private, **Work item process: Agile**.
2. **Project settings → GitHub connections** → connect your `solarops` repo. This is what makes `AB#123` in a commit message link back to the work item.
3. **Boards → Backlogs**, and build the backlog (§4 below).

### If you also mirror the repo into Azure Repos (optional, ~20 min)

Worth doing once so you've configured branch policies with your own hands — it's a guaranteed interview topic. **Repos → Branches → `main` → ⋯ → Branch policies:**

| Policy | Value |
|---|---|
| Minimum number of reviewers | 1 |
| Allow requestors to approve their own changes | ✅ (solo only — pair it with the 24-hour self-review) |
| Reset code reviewer votes when there are new changes | ✅ |
| **Check for linked work items** | **Required** ← this is what keeps the traceability chain unbroken |
| Check for comment resolution | Required |
| Limit merge types | **Squash merge only** |
| Build validation | Add `azure-pipelines.yml`, trigger Automatic, policy **Required** (week 3) |

---

## 4. Build the backlog

Open `docs/BACKLOG.md` (in this scaffold) — it's every requirement from the capstone spec, pre-written as work items. Create them in Azure Boards:

- **5 Epics** — one per phase, plus "Process & workflow"
- **Features** under each epic for the major areas
- **User Stories** for each numbered requirement: R1.1 … R4.5 and P1.1 … P4.5

That is 92 work items. It takes about 45 minutes and it is genuinely worth it: from week 1 onward you never write code that isn't against a work item, and by week 20 you have an unbroken chain from requirement to deployed release.

**Shortcut:** **Boards → Backlogs → ⋯ → Import Work Items** and upload `docs/backlog-azure-boards.csv`. That creates all 92 in one go. CSV import does not carry parent-child links, so spend 15 minutes afterwards dragging Features under Epics and Stories under Features in the backlog view.

---

## 5. Verify the whole chain works

Before you call setup done, prove the machinery end to end with a throwaway change:

```bash
git switch -c chore/0001-verify-pipeline
echo "" >> README.md
git commit -am "chore: verify the branch protection and CI chain"
git push -u origin chore/0001-verify-pipeline
gh pr create --fill
```

Then check all six:

- [ ] `git push origin main` is **rejected** — try it, you want to see the error
- [ ] The commit-msg hook rejects `git commit -m "wip"` — try that too
- [ ] The PR cannot be merged without an approval
- [ ] CI ran and appears on the PR
- [ ] Squash is the only merge option offered
- [ ] After merge, `main` has exactly one new commit

If all six hold, the process is real. Delete the branch and start week 1.

---

## 6. Find your PR-swap partner

The one item on this list you cannot substitute for, and the one most easily postponed. One person, one PR each, every week.

Where to look: a former colleague, the .NET Discord or r/dotnet, a local .NET meetup, an ex-classmate, or a study-group post on LinkedIn ("mid-level .NET dev doing a 20-week senior push, looking for a weekly PR-review swap partner" is a post that gets replies).

**Fallback if nobody bites in week 1:** review open pull requests in an active .NET open-source repo instead. You don't need commit rights to leave a thoughtful review, and doing it on a well-run repo teaches you the standard faster than any article. Start with one a week and keep logging it in `docs/review-log.md`.
