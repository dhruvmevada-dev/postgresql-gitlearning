# PostgreSQL Git Learning Playground

This repository is a shared playground for learning PostgreSQL and Git together. PostgreSQL queries, experiments, notes, and related files are managed with Git so everyone can practice version control while working on database topics.

## Database

The learning database is named `postgresql_learning`.

This project is for practicing PostgreSQL concepts, queries, and collaboration. Installation and connection instructions are intentionally kept outside this README.

## Organizing your work

There is no required folder structure. Organize your work in the way that makes sense for the topic.

You may put related query files together in one folder, create separate folders for topics, keep multiple related queries in one file, or use one file per query or exercise. Add notes, examples, test data, and supporting scripts wherever useful.

Keep filenames descriptive and never commit passwords, credentials, or machine-specific configuration.

## Branch policy

> **Warning: Do not push directly to the `main` branch.**

- `main` is the protected project track. Do not push work directly to it.
- `development` is the working branch for completed work that is ready to be shared or reviewed.
- Create your own branch for every task, experiment, or feature.
- When your work is complete, merge your branch into `development`.
- Pull regularly from `development`, especially before merging, so your branch includes the latest shared changes.
- Keep commits focused and explain what changed.

## Learning Git

See [hints.md](hints.md) for Git commands from beginner through intermediate level, including what each command does and when to use it.

## Project principles

- Learn by making small, reversible changes.
- Keep PostgreSQL examples understandable and reusable.
- Review changes before sharing them.
- Collaborate through branches and merges instead of direct changes to shared branches.
