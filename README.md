# Analytics Engineering Starter (dbt + Airflow + Warehouse)

This repository is a real-world style example for a **Senior Data Analytics Engineer**. It demonstrates:
- dbt project with staging → intermediate → marts layers
- CI for SQL lint and dbt tests
- Airflow ELT orchestration (with Airbyte handoff)
- Warehouse setup for **BigQuery** and **Snowflake** (choose one)
- Data quality & observability via dbt tests (Elementary-ready)
- BI stubs (Looker/Tableau/Power BI) + Sheets export pattern
- Documentation: architecture, lineage, glossary, SLAs

> Domain: e-commerce (orders, customers, products, payments). Replace with your company's domain as needed.

## Quickstart

1. **Choose a warehouse**: BigQuery or Snowflake (see `warehouse/`).
2. **Create a profile** from `dbt/profiles.yml.example` and set env vars from `.env.example`.
3. **Seed sample data** (optional): `dbt seed` or load CSVs from `data/raw/`.
4. **Run models**: `dbt deps && dbt build`.
5. **Orchestrate**: Start Airflow and enable the `elt_ecommerce` DAG.
6. **Observe**: Review `target/` for documentation and test results (`dbt docs generate && dbt docs serve`).

## Repo Map

```
.
├── .github/workflows/ci.yml
├── .gitignore
├── .env.example
├── LICENSE
├── Makefile
├── README.md
├── data/
│   └── raw/ (sample CSVs)
├── dbt/
│   ├── dbt_project.yml
│   ├── packages.yml
│   ├── profiles.yml.example
│   ├── macros/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── marts/
│   └── tests/
├── docs/
│   ├── architecture.md
│   ├── glossary.md
│   └── lineage.md
├── observability/
│   └── elementary/ (config stub)
├── orchestration/
│   ├── airflow/dags/elt_ecommerce.py
│   └── airbyte/connections/ecommerce.json
├── warehouse/
│   ├── bigquery/ddl.sql
│   └── snowflake/ddl.sql
└── bi/
    ├── looker/README.md
    ├── powerbi/README.md
    ├── tableau/README.md
    └── sheets/exports.md
```

## What This Shows
- **Data Architecture & Modeling**: layered models, surrogate keys, dimensions/facts, SCD, snapshots-ready.
- **ETL/ELT**: ingest (Airbyte placeholder) → load (warehouse DDL) → transform (dbt) → serve (BI).
- **Governance**: naming, ownership, SLAs, tests, documentation & lineage.
- **Performance**: partitioning, incremental models, surrogate keys, stats recommendations.
- **Collaboration**: clear READMEs, Makefile, CI, environment examples.

