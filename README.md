# Hockey Analytics

An end-to-end data platform modeled on what an NHL hockey operations
department might use: daily ingestion of game, player and standings data from
the NHL API, layered transformations in a warehouse, and (eventually) a web app
for analysis and visualization.

## Architecture

```mermaid
flowchart LR
    A[NHL API] -->|dlt| B[GCS<br/>raw JSON]
    B --> C[BigQuery<br/>bronze]
    C -->|dbt| D[silver]
    D -->|dbt| E[gold]
    E --> F[Web app]
```

| Layer | Tool | Purpose |
|---|---|---|
| Ingestion | dlt | Pull API responses and land them as raw JSON in GCS |
| Storage | GCS, BigQuery | Raw files kept for replay; bronze/silver/gold datasets |
| Transformation | dbt | Clean, deduplicate and model data; data tests |
| Orchestration | Airflow | Daily scheduling and backfills (planned) |
| Serving | Streamlit + Plotly | Interactive visuals (planned) |

## Status

- [x] dlt ingestion: team standings, games, player game stats
- [x] Raw API responses landed in GCS, partitioned by ingest date
- [x] dbt project with initial silver models
- [x] Gold models: daily standings, player daily/season stats
- [ ] Airflow DAG for daily runs and backfills
- [ ] Web app on Cloud Run
- [ ] CI with GitHub Actions

## Design decisions

- **Raw files are kept in GCS.** Every API pull is stored as-is, so any layer
  can be rebuilt without re-calling the API.
- **Bronze is append-only.** Silver deduplicates to the latest version of each
  record, so stat corrections are captured instead of silently overwritten.
- **Nested JSON is kept intact in bronze** and extracted in silver, keeping
  ingestion simple and parsing logic in version-controlled SQL.

## Repo layout

```
ingestion/   dlt sources and pipelines
dbt/         dbt project (silver and gold models, tests)
```