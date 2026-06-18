select
  invoice_id,
  customer_id,
  subscription_id,
  cast(invoice_date as date) as invoice_date,
  cast(due_date as date) as due_date,
  cast(amount as numeric) as amount,
  invoice_status
from {{ ref('invoices') }}
