select
  invoices.customer_id,
  sum(invoices.amount) as invoiced_amount,
  sum(case when invoices.invoice_status = 'paid' then invoices.amount else 0 end) as paid_invoice_amount,
  sum(coalesce(payments.amount, 0)) as collected_amount,
  count_if(invoices.invoice_status in ('open', 'uncollectible')) as unpaid_invoice_count
from {{ ref('stg_invoices') }} as invoices
left join {{ ref('stg_payments') }} as payments
  on invoices.invoice_id = payments.invoice_id
group by 1
