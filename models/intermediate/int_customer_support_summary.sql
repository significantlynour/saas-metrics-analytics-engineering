select
  customer_id,
  count(*) as ticket_count,
  count_if(status = 'open') as open_ticket_count,
  count_if(priority in ('high', 'urgent')) as high_priority_ticket_count,
  avg(date_diff('hour', created_at, coalesce(resolved_at, created_at))) as avg_hours_to_resolve
from {{ ref('stg_support_tickets') }}
group by 1
