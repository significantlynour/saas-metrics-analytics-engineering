select *
from {{ ref('fact_subscription_months') }}
where active_mrr < 0
   or churned_mrr < 0
