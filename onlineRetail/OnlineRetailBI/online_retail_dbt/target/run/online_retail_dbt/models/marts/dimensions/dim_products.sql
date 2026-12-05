
  
    

  create  table "online_retail_dw"."analytics"."dim_products__dbt_tmp"
  
  
    as
  
  (
    

select
    stock_code,
    max(description) as product_description
from "online_retail_dw"."analytics"."stg_online_retail"
where stock_code is not null
group by stock_code
  );
  