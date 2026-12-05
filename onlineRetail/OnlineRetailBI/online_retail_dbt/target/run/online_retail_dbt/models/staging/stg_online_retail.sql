
  create view "online_retail_dw"."analytics"."stg_online_retail__dbt_tmp"
    
    
  as (
    with source as (

    select *
    from "online_retail_dw"."raw"."raw_online_retail"

),

cleaned as (

    select
        trim(invoice_no::text) as invoice_no,
        trim(stock_code::text) as stock_code,

        nullif(trim(description::text), '') as description,

        quantity::integer as quantity,
        invoice_date::timestamp as invoice_date,
        unit_price::numeric(12,2) as unit_price,

        case
            when customer_id is null then null
            when lower(customer_id::text) in ('nan', 'none', '') then null
            else customer_id::numeric::bigint
        end as customer_id,

        trim(country::text) as country

    from source

)

select *
from cleaned
where invoice_no is not null
  );