# CloudDesk dbt Project (ALY6600 Mini Project 2)

Darpan Radadiya, ALY6600 Data Warehousing and Querying, Northeastern University.

CloudDesk is a B2B SaaS company. This project turns four raw tables into
tested, documented marts in Google BigQuery.

## Layers

| Layer | Folder | Materialized | BigQuery dataset |
|---|---|---|---|
| Raw (loaded CSV) | n/a | table | `aly6600_mp2_raw` |
| Staging | `models/staging` | view | `aly6600_mp2_staging` |
| Intermediate | `models/intermediate` | view | `aly6600_mp2_intermediate` |
| Marts | `models/marts` | table | `aly6600_mp2_marts` |
| Snapshot | `snapshots` | table | `aly6600_mp2_snapshots` |

## Models

- `stg_accounts`, `stg_subscriptions`, `stg_users`, `stg_tickets`: one per source table. Cleaning and casting only.
- `int_tickets_enriched`: adds `is_closed`, dates and `resolution_hours`.
- `int_account_summary`: rolls subscriptions and users up to one row per account.
- `fct_tickets`: one row per ticket.
- `dim_account`, `dim_date`: dimensions for the ticket fact.
- `snap_subscriptions`: SCD Type 2 history of plan, seats, MRR and status (check strategy).

## Run it

```bash
dbt debug
dbt run
dbt snapshot
dbt test
dbt docs generate && dbt docs serve   # lineage graph (DAG)
```
