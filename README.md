# dbt Lab (Learning Project)

This is a beginner-friendly local dbt project using **DuckDB**.
It now also includes a **PostgreSQL** target for learning adapter differences.

For command explanations, see [DBT_COMMANDS_GUIDE.md](DBT_COMMANDS_GUIDE.md).
For security best practices, see [SECURITY_GUIDE.md](SECURITY_GUIDE.md).
For additional adapter examples (Snowflake, BigQuery, etc.), see [ADAPTER_EXAMPLES.md](ADAPTER_EXAMPLES.md).

## What you will practice

- Project structure (`models`, `seeds`, `tests`)
- `ref()` dependencies
- Staging, intermediate, and marts layers
- Data tests with `schema.yml`
- Running docs

## 1) Setup

Create and activate a virtual environment, then install dependencies:

- Install from [requirements.txt](requirements.txt)

## 2) Configure profile

This repo includes a local profile at [profiles/profiles.yml](profiles/profiles.yml).

Set:

- `DBT_PROFILES_DIR=./profiles`

This makes dbt use the local DuckDB profile instead of `~/.dbt/profiles.yml`.

### Optional: start PostgreSQL locally with Podman

Start local Postgres (container name: `dbt-lab-postgres`):

- `podman run -d --name dbt-lab-postgres -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=dbt_lab -p 5432:5432 postgres:16`

Check it is ready:

- `podman exec dbt-lab-postgres pg_isready -U postgres -d dbt_lab`

Stop it later:

- `podman stop dbt-lab-postgres`

## 3) Run the lab

From the project root:

1. `dbt debug`
2. `dbt seed`
3. `dbt run`
4. `dbt test`
5. `dbt docs generate`
6. `dbt docs serve`

### Run with a specific database target

- Default target is DuckDB (`duckdb`) from [profiles/profiles.yml](profiles/profiles.yml)
- To run on Postgres, add `--target postgres`

Examples:

- `dbt debug --target postgres`
- `dbt seed --target postgres`
- `dbt run --target postgres`
- `dbt test --target postgres`

## 4) Explore the learning flow

- Raw seed tables:
  - [seeds/raw_customers.csv](seeds/raw_customers.csv)
  - [seeds/raw_orders.csv](seeds/raw_orders.csv)
- Staging:
  - [models/staging/stg_customers.sql](models/staging/stg_customers.sql)
  - [models/staging/stg_orders.sql](models/staging/stg_orders.sql)
- Intermediate:
  - [models/intermediate/int_customer_orders.sql](models/intermediate/int_customer_orders.sql)
- Marts:
  - [models/marts/dim_customers.sql](models/marts/dim_customers.sql)
  - [models/marts/fct_orders.sql](models/marts/fct_orders.sql)
- Tests:
  - [models/schema.yml](models/schema.yml)

## Suggested exercises

1. Add a new seed file for products and build `stg_products`.
2. Add a `fct_order_items` table.
3. Add custom generic tests in `macros/`.
4. Convert one mart model to incremental.
5. Add a snapshot in `snapshots/` for order status history.
