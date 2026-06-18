select
  customers.signup_month,
  subscription_months.month_start,
  date_diff('month', customers.signup_month, subscription_months.month_start) as months_since_signup,
  count(distinct customers.customer_id) as cohort_customers,
  count(distinct case when subscription_months.active_mrr > 0 then customers.customer_id end) as retained_customers,
  round(
    count(distinct case when subscription_months.active_mrr > 0 then customers.customer_id end)::numeric
    / nullif(count(distinct customers.customer_id), 0),
    4
  ) as retention_rate
from {{ ref('dim_customers') }} as customers
left join {{ ref('fact_subscription_months') }} as subscription_months
  on customers.customer_id = subscription_months.customer_id
group by 1, 2, 3
order by 1, 2
