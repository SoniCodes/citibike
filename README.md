# Citi Bike: which stations run empty at rush hour?

Two people learning SQL by answering one question with real data.

## The question

Which Citi Bike stations run out of bikes during rush hour, for how long, and does weather change it?

## Roles

- **Analyst:** queries, data cleaning, dbt models and tests, the Metabase dashboard, and the write-up of the finding.
- **Platform:** the database, data loading, CI/CD, access, backups and alerts.

## The data

| Table | One row is | Source |
|---|---|---|
| `trips` | One ride: bike type, start and end time, start and end station, member or casual | Citi Bike monthly trip files ([System Data](https://citibikenyc.com/system-data)). Files starting with `JC` are Jersey City. |
| `stations` | One station: name, location, number of docks | Citi Bike's live GBFS `station_information` feed |
| `station_status` | Bikes and empty docks at one station at one moment | Our poller, which saves a snapshot of the GBFS `station_status` feed every few minutes |
| `weather` | One day: rain, snow, temperature | NOAA daily summaries, Central Park station |

Citi Bike doesn't publish past station status, so our station history starts the day the poller starts.

## Repo layout

```
README.md      this file
.gitignore     files git never tracks
handoffs/      one note per person per work session
questions/     each week's 3 questions and both people's answers
```

Coming later: `compose.yaml` and `.env.example` (Postgres and Metabase), `sql/` (schema and roles), `loaders/` (trip loader and station poller), `dbt/` and `.github/workflows/`.

## How we work

- Every change goes on its own branch and through a pull request the other person reviews. `main` is protected, so direct pushes are rejected.
- Every work session ends with a handoff note in `handoffs/`.
- Never commit passwords, tokens, `.env` files or IP addresses. `.env.example` lists the variable names only.

## Phases

| Phase | Dates | What |
|---|---|---|
| 1. Foundation | Dec 3 to Dec 13, 2026 | Stack up, logins, one month of trips, single-table SQL |
| 2. Joins and the pipeline | Dec 14 to Jan 3 | Station-status poller first, trip loader, stations and weather tables, joins, cleaning |
| 3. dbt and CI/CD | Jan 4 to Jan 31, 2027 | Queries move into dbt with tests; every pull request runs them |
| 4. Hard SQL and the finding | Feb 1 to Mar 14 | CTEs, window functions, empty-station streaks, indexes, dashboard and write-up |
| 5. Optional | Mar 15 to Apr 4 | The poller runs as a Kubernetes CronJob |

**Status:** Phase 1.
