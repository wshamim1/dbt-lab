# dbt Security Guide - Profiles & Credentials

## Risk: Hardcoded Credentials

Your current [profiles/profiles.yml](profiles/profiles.yml) contains:
```yaml
postgres:
  user: postgres
  password: postgres
  host: localhost
```

**Problem**: If you commit this to Git, credentials are exposed forever in history.

## Best Practices

### 1) Use Environment Variables (Recommended for learning & local dev)

Use `{{ env_var() }}` in profiles.yml:

```yaml
dbt_lab_profile:
  target: duckdb
  outputs:
    postgres:
      type: postgres
      host: "{{ env_var('DBT_POSTGRES_HOST') }}"
      user: "{{ env_var('DBT_POSTGRES_USER') }}"
      password: "{{ env_var('DBT_POSTGRES_PASSWORD') }}"
      port: 5432
      dbname: dbt_lab
      schema: public
      threads: 4
```

Then set env vars in your shell:

```bash
export DBT_POSTGRES_HOST=localhost
export DBT_POSTGRES_USER=postgres
export DBT_POSTGRES_PASSWORD=postgres
```

Or create a `.env` file (but add to `.gitignore`):

```
DBT_POSTGRES_HOST=localhost
DBT_POSTGRES_USER=postgres
DBT_POSTGRES_PASSWORD=postgres
```

Then source it:

```bash
source .env
```

### 2) .gitignore Protection

Your [.gitignore](.gitignore) should exclude:

```
profiles/
.env
secrets.yml
~/.dbt/
```

Check it's configured:
```bash
git status profiles/
```

Should show: `nothing to commit` (profiles are untracked).

### 3) Default to ~/.dbt/profiles.yml

Instead of local `profiles/` folder:

```bash
mkdir -p ~/.dbt
# Create ~/.dbt/profiles.yml with your credentials (system-wide, not in repo)
```

Then don't use `DBT_PROFILES_DIR=./profiles` – dbt looks for `~/.dbt/profiles.yml` by default.

### 4) Use .dbt/profiles.yml + .gitignore for project override

Keep a template in the repo:

```yaml
# profiles/profiles.yml (template, safe to commit)
dbt_lab_profile:
  target: duckdb
  outputs:
    postgres:
      type: postgres
      host: "{{ env_var('DBT_POSTGRES_HOST') }}"
      user: "{{ env_var('DBT_POSTGRES_USER') }}"
      password: "{{ env_var('DBT_POSTGRES_PASSWORD') }}"
      # ... rest of config
```

Add `profiles/profiles.yml` to `.gitignore` if it has real secrets.

### 5) Secrets Management in Production

For production dbt Cloud / Airflow:

- Use **dbt Cloud's credential UI** (no files)
- Use **AWS Secrets Manager** / **Azure Key Vault** / **HashiCorp Vault**
- Use **Kubernetes Secrets** if running in K8s
- Use **environment variables** passed by CI/CD (GitHub Actions, GitLab CI, etc.)

Example GitHub Actions:

```yaml
env:
  DBT_POSTGRES_USER: ${{ secrets.DBT_POSTGRES_USER }}
  DBT_POSTGRES_PASSWORD: ${{ secrets.DBT_POSTGRES_PASSWORD }}
```

## Quick Audit Checklist

- [ ] `profiles/` in `.gitignore`
- [ ] `.env` in `.gitignore` (if using .env)
- [ ] No plaintext passwords in Git history
- [ ] Sensitive values in env vars or secrets manager
- [ ] Run `git log --all -S "password"` to check history

## For this learning lab

Since it's local & not production:

1. Keep profiles in `profiles/` (not committed to Git)
2. Use environment variables for clarity
3. Or just keep hardcoded localhost credentials (safe locally)
4. Never push to public GitHub without removing secrets first

Example for your lab:

```bash
# Create .env file (ignored by git)
cat > .env << EOF
export DBT_POSTGRES_HOST=localhost
export DBT_POSTGRES_USER=postgres
export DBT_POSTGRES_PASSWORD=postgres
EOF

# Before running dbt:
source .env
dbt run
```

Or simpler: just use environment variables directly:

```bash
export DBT_POSTGRES_HOST=localhost
export DBT_POSTGRES_USER=postgres
export DBT_POSTGRES_PASSWORD=postgres
dbt run --target postgres
```
