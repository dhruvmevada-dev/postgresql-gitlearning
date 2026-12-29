# Git Hints: Basics to Intermediate

Replace values in `<angle brackets>` with your own values.

## Inspect and save

- `git status` — shows the current branch and file state.
- `git branch` — lists local branches; `*` marks the current branch.
- `git log --oneline --decorate --graph --all` — shows compact commit history and branch merges.
- `git add <file>` — stages a file for the next commit.
- `git add .` — stages all changes below the current directory; review afterward.
- `git diff` — shows unstaged changes.
- `git diff --staged` — shows staged changes.
- `git commit -m "message"` — creates a snapshot from staged changes.

## Branches

- `git switch -c <branch>` — creates and switches to a new branch.
- `git switch <branch>` — switches to an existing branch.
- `git merge <branch>` — merges another branch into the current branch.

Create your branch from the latest `development` branch. Merge completed work into `development`; do not merge or push directly to `main`.

## Share and update

- `git remote -v` — shows configured remote URLs.
- `git fetch origin` — downloads remote information without changing files.
- `git pull origin development` — downloads and integrates changes from `development`.
- `git push -u origin <branch>` — uploads your branch and sets its upstream.

Pull regularly from `development`, especially before merging. Push your own branch, never `main`.

## Undo and inspect

- `git restore <file>` — discards unstaged changes in a file; inspect first.
- `git restore --staged <file>` — removes a file from staging while keeping its edits.
- `git show <commit-id>` — displays a commit and its changes.
- `git revert <commit-id>` — creates a new commit that reverses an earlier commit; safer for shared history.
- `git stash push -m "work in progress"` — temporarily stores uncommitted changes.
- `git stash list` — lists saved stashes.
- `git stash pop` — reapplies the latest stash.

## Resolve conflicts

When Git reports a conflict, edit the affected files and remove the `<<<<<<<`, `=======`, and `>>>>>>>` markers. Then run `git add <resolved-file>` and `git commit`.

Use `git merge --abort` to cancel a merge that is in progress.

## Safe routine

1. Update local `development`.
2. Create a personal branch from `development`.
3. Make and test your PostgreSQL changes.
4. Review and commit focused changes.
5. Pull the latest `development` changes before merging.
6. Push your personal branch.
7. Merge completed work into `development`.
