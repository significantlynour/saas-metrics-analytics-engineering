select
  subscription_id,
  customer_id,
  plan_name,
  cast(start_date as date) as start_date,
  try_cast(end_date as date) as end_date,
  status,
  billing_interval,
  cast(mrr as numeric) as mrr
from {{ ref('subscriptions') }}
