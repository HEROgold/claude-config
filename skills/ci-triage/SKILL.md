---
name: ci-triage
description: GitHub Actions work waiting on a human across HEROgold repos, such as runs held for approval, stuck runs and open bump PRs. Use when checking in on CI, when a run shows hundreds of hours, or when asked what needs approving or merging.
---

# CI triage

Run the script. It is read-only and takes about 25 seconds:

```powershell
pwsh -NoProfile -File ~/.claude/skills/ci-triage/pending-approvals.ps1   # -Owner HEROgold -Days 45 -StuckHours 1
```

Each line is one repo and branch: kind, age, repo, PR number, summary, URL.

- `approval`: GitHub holds every run on a PR that `github-actions[bot]` created or pushed to until someone with write access clicks Approve in the PR's Checks tab. This has applied since June 2026, even on same-repo branches. The run's age keeps growing while it waits, and after 30 days GitHub fails it with no jobs. A run listed at hundreds of hours is one of these, not a slow job.
- `running`: a job that really is running. Open it and find the slow step. Every job needs `timeout-minutes`, and the shared `workflow-lint.yml` fails jobs without one.
- `bot-pr`: an open bump PR waiting for a merge. An `approval` line on the same branch means its CI never ran.

Approving a run is the user's decision. Report the list with the URLs, and leave approving, closing and merging to the user unless they asked you to do it.
