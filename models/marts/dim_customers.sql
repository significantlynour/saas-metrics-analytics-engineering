select
  customers.customer_id,
  customers.company_name,
  customers.signup_date,
  date_trunc('month', customers.signup_date)::date as signup_month,
  customers.company_size,
  customers.industry,
  customers.region,
  attribution.lead_source,
  attribution.campaign,
  attribution.acquisition_cost
from {{ ref('stg_customers') }} as customers
left join {{ ref('stg_marketing_attribution') }} as attribution
  on customers.customer_id = attribution.customer_id
