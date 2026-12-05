
  
    

  create  table "online_retail_dw"."analytics"."fact_sales__dbt_tmp"
  
  
    as
  
  (
    

select
    invoice_no,
    stock_code,
    customer_id,
    country,
    invoice_date::date as date_day,

    quantity,
    unit_price,

    (quantity * unit_price)::numeric(12,2) as total_amount

from "online_retail_dw"."analytics"."stg_online_retail"

where
    quantity > 0
    and unit_price > 0
    and invoice_no not like 'C%'
  );
  