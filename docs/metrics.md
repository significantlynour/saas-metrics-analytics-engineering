# Metric Definitions

## MRR

Monthly recurring revenue is the sum of active subscription MRR for a reporting month. Churned subscriptions contribute `0` active MRR in the month they churn and populate `churned_mrr`.

## ARR

Annual recurring revenue is `MRR * 12`.

## New MRR

MRR from a customer whose previous observed monthly MRR was `0` or null.

## Expansion MRR

Positive month-over-month MRR change for an existing active customer.

## Contraction MRR

Negative month-over-month MRR change where the customer remains active.

## Churned MRR

MRR lost when a subscription reaches its churn month.

## ARPA

Average revenue per active account: ending MRR divided by active customers.

## Customer Health

Customer health is a deterministic classification using subscription status, product activation, unpaid invoices, and support signals:

- `healthy`: active and reached an activation event
- `needs_activation`: active but has not reached an activation event
- `billing_risk`: active with unpaid invoices
- `adoption_risk`: high-priority support burden with low usage
- `churned`: latest subscription month is churned

## Retention

Logo retention is calculated by signup cohort and reporting month:

```text
retained customers / cohort customers
```
