select
  event_id,
  customer_id,
  cast(event_timestamp as timestamp) as event_timestamp,
  event_name,
  user_id
from {{ ref('product_events') }}
