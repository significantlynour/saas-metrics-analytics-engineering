with monthly as (
  select
    month_start,
    customer_id,
    sum(active_mrr) as customer_mrr,
    sum(churned_mrr) as customer_churned_mrr
  from {{ ref('fact_subscription_months') }}
  group by 1, 2
),

with_previous as (
  select
    month_start,
    customer_id,
    customer_mrr,
    customer_churned_mrr,
    lag(customer_mrr) over (
      partition by customer_id
      order by month_start
    ) as previous_customer_mrr
  from monthly
)

select
  month_start,
  sum(customer_mrr) as ending_mrr,
  sum(customer_mrr) * 12 as ending_arr,
  sum(case when coalesce(previous_customer_mrr, 0) = 0 and customer_mrr > 0 then customer_mrr else 0 end) as new_mrr,
  sum(case when customer_mrr > coalesce(previous_customer_mrr, 0) and coalesce(previous_customer_mrr, 0) > 0 then customer_mrr - previous_customer_mrr else 0 end) as expansion_mrr,
  sum(case when customer_mrr < coalesce(previous_customer_mrr, 0) and customer_mrr > 0 then previous_customer_mrr - customer_mrr else 0 end) as contraction_mrr,
  sum(customer_churned_mrr) as churned_mrr,
  count_if(customer_mrr > 0) as active_customers,
  round(sum(customer_mrr) / nullif(count_if(customer_mrr > 0), 0), 2) as arpa
from with_previous
group by 1
order by 1
