select *
from {{ ref('fact_invoices') }}
where amount <= 0
