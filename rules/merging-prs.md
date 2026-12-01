# Check version labels before merging PRs

In a repo that uses bump-by-label, every merged PR with a `Major`, `Minor` or `Patch` label (in any case) starts its own bump. Merging several labeled PRs one after another starts one bump per merge. Those bumps work on the same bump branch at the same time and fail or pick the wrong version.

- Before merging, list the open PRs with their labels: `gh pr list -R <owner>/<repo> --json number,title,labels`.
- When several PRs you are about to merge carry a version label, keep the highest label on the PR you merge last, and remove it from the others with `gh pr edit <n> --remove-label <label>`. The batch then gives one bump.
- Merge one PR at a time, and wait for each push run's bump job to finish before merging the next.
