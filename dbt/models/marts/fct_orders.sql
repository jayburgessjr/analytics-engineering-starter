with e as (select * from {{ ref('int_orders_enriched') }})
select
  order_id,
  customer_id,
  customer_email,
  order_date,
  order_month,
  status,
  amount
from e
