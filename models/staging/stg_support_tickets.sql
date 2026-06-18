select
  ticket_id,
  customer_id,
  cast(created_at as timestamp) as created_at,
  try_cast(resolved_at as timestamp) as resolved_at,
  priority,
  status
from {{ ref('support_tickets') }}
