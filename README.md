# SaaS Metrics Analytics Engineering

A portfolio analytics engineering project that models a fictional B2B SaaS company from raw operational data into trusted subscription, revenue, product usage, and customer health marts.

The project is intentionally lightweight: it runs locally with `dbt-core`, `dbt-duckdb`, and seeded CSV data. The modeling patterns mirror a modern analytics stack: source-aligned staging models, business-grain intermediate models, stakeholder-ready marts, tests, documentation, and CI.

## Business Questions

- How much monthly recurring revenue did the business generate?
- Which customers expanded, contracted, churned, or reactivated?
- What is customer retention by signup cohort?
- Which accounts are healthy, at risk, or newly activated?
- How do acquisition channels relate to revenue and payback?

## Stack

- `dbt-core` for transformation, testing, and documentation
- `dbt-duckdb` for a local analytical warehouse
- Seeded CSV files for realistic raw SaaS data
- GitHub Actions for dbt validation on pull requests

Requires Python 3.10 or newer.

## Project Structure

```text
.
├── seeds/                 # Raw source-like CSVs
├── models/
│   ├── staging/           # One-to-one cleaned source models
│   ├── intermediate/      # Business logic and metric building blocks
│   └── marts/             # Stakeholder-facing analytic models
├── tests/                 # Custom data tests
├── macros/                # Reusable dbt macros
├── dashboards/            # Example dashboard spec
└── docs/                  # Metric and modeling notes
```

## Quickstart

1. Create and activate a virtual environment.

```bash
python -m venv .venv
source .venv/bin/activate
```

2. Install dependencies.

```bash
pip install -r requirements.txt
```

3. Copy the example profile.

```bash
mkdir -p ~/.dbt
cp profiles.yml ~/.dbt/profiles.yml
```

4. Build the warehouse.

```bash
dbt seed
dbt run
dbt test
```

5. Generate docs.

```bash
dbt docs generate
dbt docs serve
```

## Metric Highlights

- `mart_revenue_metrics`: monthly MRR, ARR, new business, expansion, contraction, churned MRR, active customers, ARPA
- `mart_customer_health`: customer-level health status based on subscription state, activation, product usage, payment history, and support burden
- `mart_retention_cohorts`: signup cohort retention by active subscription month

## Modeling Notes

This project makes the grain explicit in every model description and keeps business definitions in version-controlled SQL. It also includes tests that catch common analytics issues: duplicate keys, broken relationships, invalid statuses, negative revenue, and impossible subscription dates.

See [docs/metrics.md](docs/metrics.md) for metric definitions and assumptions.
