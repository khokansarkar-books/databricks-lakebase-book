# CI workflows (Chapter 5)

These are the two GitHub Actions workflows from the Chapter 5 hands-on. They are kept here,
not in `.github/workflows/`, so they do not run in this repository.

To use them in your own repository:

1. Copy both files into `.github/workflows/`.
2. Add the secrets `DATABRICKS_HOST`, `DATABRICKS_CLIENT_ID` and `DATABRICKS_CLIENT_SECRET`
   for a service principal that has a Postgres role on production (Chapter 5, Step 1).
3. Adjust the `shopstream/` paths if your migrations live somewhere else.

`pr-database.yml` creates a branch `ci-pr-<number>` from production with a one-day expiry,
applies every migration and runs the tests. `pr-database-cleanup.yml` deletes the branch
when the pull request closes.
