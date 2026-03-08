# dbt Adapter Examples

This guide shows how to configure popular data warehouse adapters in dbt.

## Currently Active

- **DuckDB** (default, local file-based)
- **PostgreSQL** (local Podman container)

## Additional Adapters (Examples)

All examples below use environment variables for security. See [SECURITY_GUIDE.md](SECURITY_GUIDE.md) for best practices.

### Snowflake

**Installation:**
```bash
pip install dbt-snowflake
```

**Profile configuration:**
```yaml
snowflake:
  type: snowflake
  account: "{{ env_var('DBT_SNOWFLAKE_ACCOUNT') }}"  # abc12345.us-east-1
  user: "{{ env_var('DBT_SNOWFLAKE_USER') }}"
  password: "{{ env_var('DBT_SNOWFLAKE_PASSWORD') }}"
  role: TRANSFORMER
  database: ANALYTICS
  warehouse: TRANSFORMING
  schema: dbt_lab
  threads: 4
  client_session_keep_alive: False
```

**Usage:**
```bash
export DBT_SNOWFLAKE_ACCOUNT=abc12345.us-east-1
export DBT_SNOWFLAKE_USER=your_user
export DBT_SNOWFLAKE_PASSWORD=your_password
dbt run --target snowflake
```

---

### BigQuery

**Installation:**
```bash
pip install dbt-bigquery
```

**Profile configuration (service account):**
```yaml
bigquery:
  type: bigquery
  method: service-account
  project: "{{ env_var('DBT_BIGQUERY_PROJECT') }}"
  dataset: dbt_lab
  threads: 4
  keyfile: /path/to/service-account.json
```

**Profile configuration (OAuth):**
```yaml
bigquery:
  type: bigquery
  method: oauth
  project: my-gcp-project
  dataset: dbt_lab
  threads: 4
```

**Usage:**
```bash
export DBT_BIGQUERY_PROJECT=my-gcp-project
dbt run --target bigquery
```

---

### Redshift

**Installation:**
```bash
pip install dbt-redshift
```

**Profile configuration:**
```yaml
redshift:
  type: redshift
  host: "{{ env_var('DBT_REDSHIFT_HOST') }}"
  user: "{{ env_var('DBT_REDSHIFT_USER') }}"
  password: "{{ env_var('DBT_REDSHIFT_PASSWORD') }}"
  port: 5439
  dbname: analytics
  schema: dbt_lab
  threads: 4
```

**Usage:**
```bash
export DBT_REDSHIFT_HOST=cluster-name.region.redshift.amazonaws.com
export DBT_REDSHIFT_USER=your_user
export DBT_REDSHIFT_PASSWORD=your_password
dbt run --target redshift
```

---

### Databricks

**Installation:**
```bash
pip install dbt-databricks
```

**Profile configuration:**
```yaml
databricks:
  type: databricks
  host: "{{ env_var('DBT_DATABRICKS_HOST') }}"
  http_path: "{{ env_var('DBT_DATABRICKS_HTTP_PATH') }}"
  token: "{{ env_var('DBT_DATABRICKS_TOKEN') }}"
  schema: dbt_lab
  threads: 4
```

**Usage:**
```bash
export DBT_DATABRICKS_HOST=dbc-abc123-def456.cloud.databricks.com
export DBT_DATABRICKS_HTTP_PATH=/sql/1.0/warehouses/abc123def456
export DBT_DATABRICKS_TOKEN=your_token
dbt run --target databricks
```

---

### SQL Server / Azure SQL

**Installation:**
```bash
pip install dbt-sqlserver
```

**Profile configuration:**
```yaml
sqlserver:
  type: sqlserver
  driver: 'ODBC Driver 18 for SQL Server'
  server: "{{ env_var('DBT_SQLSERVER_HOST') }}"
  port: 1433
  database: analytics
  schema: dbt_lab
  user: "{{ env_var('DBT_SQLSERVER_USER') }}"
  password: "{{ env_var('DBT_SQLSERVER_PASSWORD') }}"
  threads: 4
```

**Usage:**
```bash
export DBT_SQLSERVER_HOST=myserver.database.windows.net
export DBT_SQLSERVER_USER=your_user
export DBT_SQLSERVER_PASSWORD=your_password
dbt run --target sqlserver
```

---

### Trino

**Installation:**
```bash
pip install dbt-trino
```

**Profile configuration:**
```yaml
trino:
  type: trino
  host: "{{ env_var('DBT_TRINO_HOST') }}"
  port: 8080
  database: hive
  schema: dbt_lab
  user: "{{ env_var('DBT_TRINO_USER') }}"
  threads: 4
```

**Usage:**
```bash
export DBT_TRINO_HOST=trino.example.com
export DBT_TRINO_USER=your_user
dbt run --target trino
```

---

## How to Add a New Adapter

1. **Install the adapter package:**
   ```bash
   pip install dbt-<adapter-name>
   ```

2. **Add configuration to** [profiles/profiles.yml](profiles/profiles.yml):
   - Use environment variables for sensitive data
   - Set appropriate `type:` field

3. **Export environment variables:**
   ```bash
   export DBT_<ADAPTER>_<FIELD>=value
   ```

4. **Test connection:**
   ```bash
   dbt debug --target <adapter-name>
   ```

5. **Run models:**
   ```bash
   dbt run --target <adapter-name>
   ```

---

## Adapter Comparison

| Adapter | Type | Common Use Case | Performance |
|---------|------|----------------|-------------|
| **DuckDB** | Local file | Development, testing | Fast (local) |
| **Postgres** | OLTP/OLAP | App databases, local dev | Medium |
| **Snowflake** | Cloud DW | Enterprise analytics | Very fast |
| **BigQuery** | Cloud DW | Google Cloud analytics | Very fast |
| **Redshift** | Cloud DW | AWS analytics | Fast |
| **Databricks** | Lakehouse | Data science + analytics | Very fast |
| **SQL Server** | OLTP/DW | Microsoft stack | Medium |
| **Trino** | Query engine | Federated queries | Fast |

---

## References

- [dbt Adapter Documentation](https://docs.getdbt.com/docs/supported-data-platforms)
- [dbt-core on PyPI](https://pypi.org/project/dbt-core/)
- [Available dbt adapters](https://docs.getdbt.com/docs/connect-adapters)
