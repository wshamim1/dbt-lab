# dbt Commands Guide (Learning Lab)

This document explains the core commands you are using in this project.

This lab has two targets in [profiles/profiles.yml](profiles/profiles.yml):
- `duckdb` (default)
- `postgres`

Use `--target postgres` on any command when you want PostgreSQL instead of DuckDB.

## Local PostgreSQL (Podman)

Start Postgres:
- `podman run -d --name dbt-lab-postgres -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=dbt_lab -p 5432:5432 postgres:16`

Check readiness:
- `podman exec dbt-lab-postgres pg_isready -U postgres -d dbt_lab`

Stop Postgres:
- `podman stop dbt-lab-postgres`

## 1) `dbt debug`

Checks whether your dbt setup is healthy.

What it validates:
- `dbt_project.yml` is readable
- Profile configuration is valid (from `DBT_PROFILES_DIR`)
- Adapter connection works
- Required paths exist

Use it when:
- Starting a new environment
- You changed profile/config
- You see connection/config errors

Examples:
- `dbt debug` (checks default target: `duckdb`)
- `dbt debug --target postgres` (checks postgres target)

---

## 2) `dbt seed`

Loads CSV files from [seeds/raw_customers.csv](seeds/raw_customers.csv) and [seeds/raw_orders.csv](seeds/raw_orders.csv) into database tables.

In this lab:
- `raw_customers.csv` -> table `raw_customers`
- `raw_orders.csv` -> table `raw_orders`

Use it when:
- Seed CSV files are added or changed
- You want to refresh base sample data

Examples:
- `dbt seed` (loads to DuckDB)
- `dbt seed --target postgres` (loads to PostgreSQL)

---

## 3) `dbt run`

Builds SQL models in dependency order.

In this lab it builds:
- Staging models in [models/staging/stg_customers.sql](models/staging/stg_customers.sql) and [models/staging/stg_orders.sql](models/staging/stg_orders.sql)
- Intermediate model in [models/intermediate/int_customer_orders.sql](models/intermediate/int_customer_orders.sql)
- Mart models in [models/marts/dim_cu

Examples:
- `dbt run` (builds on DuckDB)
- `dbt run --target postgres` (builds on PostgreSQL)
- `dbt run --select stg_customers` (build only one model)stomers.sql](models/marts/dim_customers.sql) and [models/marts/fct_orders.sql](models/marts/fct_orders.sql)

Use it when:
- Model SQL is changed
- You want refreshed transformed data

---

## 4) `dbt test`

Runs data quality tests declared in [models/schema.yml](models/schema.yml).


Examples:
- `dbt test` (tests DuckDB models)
- `dbt test --target postgres` (tests PostgreSQL models)
In this lab, tests include:
- `not_null`
- `unique`
- `relationships`
- `accepted_values`

Use it when:
- After `dbt seed` / `dbt run`
- Before trusting outputs

---

## 5) `dbt docs generate`

Builds documentation artifacts (metadat

Examples:
- `dbt docs generate` (generates docs for DuckDB)
- `dbt docs generate --target postgres` (generates docs for PostgreSQL)a + lineage) into `target/`.

What it includes:
- Model descriptions
- Column/test metadata
- DAG lineage from `ref()` dependencies

Use it when:
- Docs are outdated
- You changed models/tests/descriptions
Examples:
- `dbt docs serve` (serves docs for DuckDB)
- `dbt docs serve --target postgres` (serves docs for PostgreSQL)


---

## Target Selection Summary

This project has **two targets** in [profiles/profiles.yml](profiles/profiles.yml):

| Target | Type | Default | How to Use |
|--------|------|---------|-----------|
| `duckdb` | Local file-based DB | Yes | No flag needed; `dbt run` |
| `postgres` | Remote (Podman) | No | Use `--target postgres`; `dbt run --target postgres` |

### All commands work with both targets. Simply add `--target postgres` to any command to switch.

---

## 6) `dbt docs serve`

Starts a local web server to view generated dbt docs in a browser.

Use it when:
- You want an interactive view of lineage, SQL, and tests

Note:
- Run `dbt docs generate` first.

How to confirm which database/adapter is being used:
- Run `dbt debug` and check the line: `Registered adapter: duckdb=...`
- Check [profiles/profiles.yml](profiles/profiles.yml): `type: duckdb`
- Check generated artifact [target/manifest.json](target/manifest.json) and find `metadata.adapter_type` (it should be `duckdb`)

- To verify active target/adapter, run `dbt debug` or `dbt debug --target postgres`.
---

## Recommended order for this lab

1. `dbt debug`
2. `dbt seed`
3. `dbt run`
4. `dbt test`
5. `dbt docs generate`
6. `dbt docs serve`

Postgres version of the same flow:

1. `dbt debug --target postgres`
2. `dbt seed --target postgres`
3. `dbt run --target postgres`
4. `dbt test --target postgres`
5. `dbt docs generate --target postgres`
6. `dbt docs serve --target postgres`

## Quick troubleshooting

- If terminal says `dbt: command not found`, activate your Python environment first.
- If profile errors appear, verify `DBT_PROFILES_DIR=./profiles`.
- If tests fail, inspect [models/schema.yml](models/schema.yml) and model outputs.