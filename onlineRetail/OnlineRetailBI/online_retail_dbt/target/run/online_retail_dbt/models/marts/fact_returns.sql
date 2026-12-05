
  
    

  create  table "online_retail_dw"."analytics"."fact_returns__dbt_tmp"
  
  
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
    (quantity * unit_price)::numeric(12,2) as return_amount
from "online_retail_dw"."analytics"."stg_online_retail"
where
    quantity < 0
    or invoice_no like 'C%'
  );
  