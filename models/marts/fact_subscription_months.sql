select
  subscription_id,
  customer_id,
  plan_name,
  month_start,
  subscription_month_status,
  active_mrr,
  active_mrr * 12 as active_arr,
  churned_mrr
from {{ ref('int_subscription_months') }}
