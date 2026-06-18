with recursive subscription_months as (
  select
    subscription_id,
    customer_id,
    plan_name,
    status,
    start_date,
    coalesce(end_date, date '2024-12-31') as reporting_end_date,
    date_trunc('month', start_date)::date as month_start,
    mrr
  from {{ ref('stg_subscriptions') }}

  union all

  select
    subscription_id,
    customer_id,
    plan_name,
    status,
    start_date,
    reporting_end_date,
    (month_start + interval '1 month')::date as month_start,
    mrr
  from subscription_months
  where (month_start + interval '1 month')::date <= date_trunc('month', reporting_end_date)::date
)

select
  subscription_id,
  customer_id,
  plan_name,
  month_start,
  case
    when status = 'churned' and month_start = date_trunc('month', reporting_end_date)::date then 'churned'
    else 'active'
  end as subscription_month_status,
  case
    when status = 'churned' and month_start = date_trunc('month', reporting_end_date)::date then 0
    else mrr
  end as active_mrr,
  case
    when status = 'churned' and month_start = date_trunc('month', reporting_end_date)::date then mrr
    else 0
  end as churned_mrr
from subscription_months
