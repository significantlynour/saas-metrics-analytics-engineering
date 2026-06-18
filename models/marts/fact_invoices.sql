select
  invoices.invoice_id,
  invoices.customer_id,
  invoices.subscription_id,
  invoices.invoice_date,
  invoices.due_date,
  invoices.amount,
  invoices.invoice_status,
  payments.payment_id,
  payments.payment_date,
  payments.payment_status,
  payments.payment_method,
  payments.amount as payment_amount
from {{ ref('stg_invoices') }} as invoices
left join {{ ref('stg_payments') }} as payments
  on invoices.invoice_id = payments.invoice_id
