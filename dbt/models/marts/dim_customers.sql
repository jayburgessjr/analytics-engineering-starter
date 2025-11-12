with c as (select * from {{ ref('stg_customers') }})
select
  {{ surrogate_key(["cast(customer_id as string)"]) }} as customer_sk,
  customer_id,
  email,
  country,
  created_at
from c
