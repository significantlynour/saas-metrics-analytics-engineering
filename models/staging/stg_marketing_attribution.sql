select
  customer_id,
  lead_source,
  campaign,
  cast(acquisition_cost as numeric) as acquisition_cost
from {{ ref('marketing_attribution') }}
