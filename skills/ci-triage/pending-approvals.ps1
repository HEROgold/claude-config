# Lists GitHub Actions work that waits on a human, across one owner's repos:
#   approval  runs held at action_required (bot-created or bot-updated PRs, Copilot PRs, fork PRs)
#   running   runs queued, waiting or in progress for longer than -StuckHours
#   bot-pr    an open PR authored by github-actions[bot], such as a bump-by-label PR
# Runs are grouped into one line per repo, kind and branch. Output is tab-separated, oldest first:
# kind, age in hours, repo, PR number, summary, url.
# Read-only. It never approves, re-runs or cancels anything. Needs PowerShell 7 and gh.

param(
    [string]$Owner = 'HEROgold',
    # Only repos pushed to in this many days are scanned.
    [int]$Days = 45,
    [int]$StuckHours = 1
)

$ErrorActionPreference = 'Stop'
$now = [DateTimeOffset]::UtcNow
$since = $now.AddDays(-$Days).ToString('yyyy-MM-dd')
$hours = { param($iso) [math]::Round(($now - [DateTimeOffset]::Parse($iso)).TotalHours) }

$repos = gh repo list $Owner -L 300 --no-archived --json name,pushedAt --jq ".[] | select(.pushedAt >= `"$since`") | .name"

$runs = $repos | ForEach-Object -ThrottleLimit 8 -Parallel {
    $repo = $_
    $jq = '.workflow_runs[] | [.created_at, ((.pull_requests | map(.number) | first) // ""), .head_branch, .html_url] | @tsv'
    foreach ($status in 'action_required', 'queued', 'waiting', 'in_progress') {
        $kind = if ($status -eq 'action_required') { 'approval' } else { 'running' }
        gh api "repos/$using:Owner/$repo/actions/runs?status=$status&per_page=100&created=>=$using:since" --jq $jq |
            ForEach-Object {
                $f = $_ -split "`t"
                [pscustomobject]@{ kind = $kind; repo = $repo; created = $f[0]; pr = $f[1]; branch = $f[2]; url = $f[3] }
            }
    }
}

$items = @(
    $runs | Group-Object kind, repo, branch | ForEach-Object {
        $oldest = $_.Group | Sort-Object created | Select-Object -First 1
        $age = & $hours $oldest.created
        if ($oldest.kind -eq 'running' -and $age -lt $StuckHours) { return }
        [pscustomobject]@{ kind = $oldest.kind; hours = $age; repo = $oldest.repo; number = $oldest.pr
            title = "$($_.Count) run(s) on $($oldest.branch)"; url = $oldest.url }
    }
    gh search prs --owner $Owner --author 'app/github-actions' --state open -L 100 --json repository,number,title,createdAt,url |
        ConvertFrom-Json | ForEach-Object {
            [pscustomobject]@{ kind = 'bot-pr'; hours = (& $hours $_.createdAt); repo = $_.repository.name
                number = $_.number; title = $_.title; url = $_.url }
        }
)

$items | Sort-Object hours -Descending | ForEach-Object {
    "{0}`t{1}h`t{2}`t{3}`t{4}`t{5}" -f $_.kind, $_.hours, $_.repo, $_.number, $_.title, $_.url
}
if ($items.Count -eq 0) { "nothing waiting in $($repos.Count) repos" }
