-- Snowflake DDL for raw schema
create schema if not exists raw;

create or replace table raw.orders (
  order_id number,
  customer_id number,
  order_date date,
  status string,
  amount number(38,2)
);

create or replace table raw.customers (
  customer_id number,
  email string,
  country string,
  created_at timestamp_ntz
);

create or replace table raw.products (
  product_id number,
  sku string,
  name string,
  category string,
  price number(38,2)
);
