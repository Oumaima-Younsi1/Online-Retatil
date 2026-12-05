
{{ config(materialized='table') }}

select
    country,
    count(distinct invoice_no) as total_orders,
    count(distinct customer_id) as total_customers
from {{ ref('stg_online_retail') }}
where country is not null
group by country
