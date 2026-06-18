# Executive Dashboard Spec

This project does not require a BI tool to run, but the marts are designed for a dashboard with these sections.

## Revenue Overview

- Ending MRR
- Ending ARR
- Active customers
- ARPA
- New, expansion, contraction, and churned MRR by month

Source model: `mart_revenue_metrics`

## Retention

- Signup cohort retention heatmap
- Months since signup
- Retained customers and retention rate

Source model: `mart_retention_cohorts`

## Customer Health

- Customer health status distribution
- Customers at billing or adoption risk
- MRR by health status
- Open tickets and unpaid invoices by account

Source model: `mart_customer_health`
