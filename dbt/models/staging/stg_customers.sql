with src as (
  select * from {{ source('raw', 'customers') }}
)
select
  cast(customer_id as int) as customer_id,
  lower(email) as email,
  upper(country) as country,
  cast(created_at as timestamp) as created_at
from src
