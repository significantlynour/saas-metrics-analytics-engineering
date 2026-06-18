with latest_subscription_month as (
  select *
  from {{ ref('fact_subscription_months') }}
  qualify row_number() over (
    partition by customer_id
    order by month_start desc
  ) = 1
)

select
  customers.customer_id,
  customers.company_name,
  customers.signup_date,
  customers.company_size,
  customers.industry,
  customers.region,
  customers.lead_source,
  customers.acquisition_cost,
  latest_subscription_month.plan_name,
  latest_subscription_month.month_start as latest_subscription_month,
  latest_subscription_month.subscription_month_status,
  latest_subscription_month.active_mrr,
  coalesce(usage.total_events, 0) as total_events,
  coalesce(usage.active_users, 0) as active_users,
  coalesce(usage.reached_activation_event, false) as reached_activation_event,
  coalesce(payments.unpaid_invoice_count, 0) as unpaid_invoice_count,
  coalesce(support.ticket_count, 0) as ticket_count,
  coalesce(support.open_ticket_count, 0) as open_ticket_count,
  coalesce(support.high_priority_ticket_count, 0) as high_priority_ticket_count,
  case
    when latest_subscription_month.subscription_month_status = 'churned' then 'churned'
    when coalesce(payments.unpaid_invoice_count, 0) > 0 then 'billing_risk'
    when coalesce(support.high_priority_ticket_count, 0) >= 1 and coalesce(usage.total_events, 0) <= 1 then 'adoption_risk'
    when coalesce(usage.reached_activation_event, false) then 'healthy'
    else 'needs_activation'
  end as customer_health_status
from {{ ref('dim_customers') }} as customers
left join latest_subscription_month
  on customers.customer_id = latest_subscription_month.customer_id
left join {{ ref('int_customer_product_usage') }} as usage
  on customers.customer_id = usage.customer_id
left join {{ ref('int_customer_payments') }} as payments
  on customers.customer_id = payments.customer_id
left join {{ ref('int_customer_support_summary') }} as support
  on customers.customer_id = support.customer_id
