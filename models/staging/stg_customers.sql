select
  customer_id,
  company_name,
  cast(signup_date as date) as signup_date,
  company_size,
  industry,
  region
from {{ ref('customers') }}
