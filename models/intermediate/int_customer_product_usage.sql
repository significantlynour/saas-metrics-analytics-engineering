select
  customer_id,
  min(event_timestamp)::date as first_event_date,
  max(event_timestamp)::date as last_event_date,
  count(*) as total_events,
  count(distinct user_id) as active_users,
  count_if(event_name = 'workspace_created') > 0 as created_workspace,
  count_if(event_name in ('report_created', 'dashboard_shared', 'api_key_created')) > 0 as reached_activation_event
from {{ ref('stg_product_events') }}
group by 1
