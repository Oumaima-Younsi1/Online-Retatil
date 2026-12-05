
{{ config(materialized='table') }}

select
    customer_id,
    min(country) as country
from {{ ref('stg_online_retail') }}
where customer_id is not null
group by customer_id
