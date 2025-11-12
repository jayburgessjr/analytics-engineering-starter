with o as (select * from {{ ref('stg_orders') }}),
c as (select * from {{ ref('stg_customers') }})
select
  o.order_id,
  o.customer_id,
  c.email as customer_email,
  o.order_date,
  o.status,
  o.amount,
  date_trunc('month', o.order_date) as order_month
from o
left join c using (customer_id)
