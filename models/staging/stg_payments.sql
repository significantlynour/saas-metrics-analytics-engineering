select
  payment_id,
  invoice_id,
  cast(payment_date as date) as payment_date,
  cast(amount as numeric) as amount,
  payment_status,
  payment_method
from {{ ref('payments') }}
