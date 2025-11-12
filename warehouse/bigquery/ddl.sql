-- BigQuery DDL for raw dataset and external tables (if using GCS)
create schema if not exists `${project}.${dataset}`;

-- Example raw tables (managed or external)
create table if not exists `${project}.${dataset}.orders` (
  order_id int64,
  customer_id int64,
  order_date date,
  status string,
  amount numeric
);

create table if not exists `${project}.${dataset}.customers` (
  customer_id int64,
  email string,
  country string,
  created_at timestamp
);

create table if not exists `${project}.${dataset}.products` (
  product_id int64,
  sku string,
  name string,
  category string,
  price numeric
);
