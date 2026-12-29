# Git Hints: Beginner to Intermediate

Replace anything inside `<angle brackets>` with your own value.

## The basic idea

Git moves work through three places: working files → staging area → commit history.

- Working files are the files you are editing.
- The staging area contains changes selected for the next commit.
- A commit is a saved snapshot of the project.

## Check your state

`git status` shows your current branch and whether files are untracked, modified, staged, or clean. Run it before and after most Git actions.

`git branch` lists local branches. The `*` marks the branch you are using.

`git log --oneline --decorate --graph --all` shows a compact visual history of commits and branches.

## Save changes

`git diff` shows changes that have not been staged yet.

`git add <file>` stages one file. Example: `git add "02 create tables/command-line.md"`.

`git add .` stages all changes below the current folder. Run `git status` afterward to check what was staged.

`git diff --staged` shows exactly what will be included in the next commit.

`git commit -m "Add table creation learning files"` creates a permanent snapshot from staged changes. Make commits small and give them clear messages.

## Create and use branches

Before starting work, update `development` and create your personal branch:

1. Run `git switch development` to move to the development branch.
2. Run `git pull origin development` to download the latest development work.
3. Run `git switch -c <your-branch-name>` to create and enter your branch.

Example: `git switch -c feature/create-tables`.

`git switch <branch-name>` moves to a branch that already exists.

Important: `git switch -c` creates a branch from your current commit. It does not pull anything by itself.

## Update your branch from development

Before merging, bring the newest development work into your branch:

1. Run `git switch development`.
2. Run `git pull origin development`.
3. Run `git switch <your-branch-name>`.
4. Run `git merge development`.

If you have uncommitted work, commit it or use `git stash` before switching branches.

## Merge your work into development

First save your work on your personal branch with `git status`, `git add .`, and `git commit -m "Describe your completed work"`.

Then switch to the branch that should receive the work:

1. Run `git switch development`.
2. Run `git pull origin development`.
3. Run `git merge <your-branch-name>`.

The direction is: **your branch → development**. You must run the merge while you are on `development`.

Check the result with `git status` and `git log --oneline --decorate --graph --all`.

When ready to publish the updated development branch, run `git push origin development`. Do not push directly to `main`.

## Share your personal branch

`git push -u origin <your-branch-name>` uploads your branch and connects it to its remote version. After that, `git push` is usually enough.

## Download remote information

`git fetch origin` downloads information about remote branches but does not change your current files.

`git remote -v` shows the remote repository addresses used for fetching and pushing.

## Undo safely

`git restore <file>` discards unstaged changes in a file. Inspect the file first because this can permanently remove edits.

`git restore --staged <file>` removes a file from staging but keeps its edits in your working files.

`git show <commit-id>` displays the files and changes included in a commit.

`git revert <commit-id>` creates a new commit that reverses an earlier commit. Use this for commits already shared with others.

## Temporarily set work aside

Use `git stash push -m "work in progress"` when you need to switch branches but are not ready to commit.

Use `git stash list` to see saved stashes and `git stash pop` to restore the latest one.

## Resolve a merge conflict

If both branches changed the same part of a file, Git may stop and report a conflict. Run `git status` to see the affected files.

A conflicted file contains markers such as `<<<<<<< HEAD`, `=======`, and `>>>>>>> other-branch`. Edit the file, keep the correct content, and remove all marker lines.

Then run `git add <resolved-file>` and `git commit -m "Resolve merge conflict"`.

To cancel the merge and return to the state before it began, run `git merge --abort`.

## Delete a branch after merging

Merging does not automatically delete your personal branch. When you no longer need it, run `git branch -d <your-branch-name>`.

To delete its remote copy too, run `git push origin --delete <your-branch-name>`.

## Recommended routine

1. Update local `development`.
2. Create a personal branch from `development`.
3. Work on PostgreSQL files.
4. Review with `git status` and `git diff`.
5. Stage and commit focused changes.
6. Pull the latest `development` changes before merging.
7. Switch to `development` and merge your branch.
8. Push `development` only when you are ready to publish it.

Never push directly to `main`.
