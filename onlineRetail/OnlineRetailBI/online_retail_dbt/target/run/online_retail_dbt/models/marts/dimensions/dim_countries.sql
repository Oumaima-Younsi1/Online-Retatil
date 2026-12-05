
  
    

  create  table "online_retail_dw"."analytics"."dim_countries__dbt_tmp"
  
  
    as
  
  (
    

select
    country,
    count(distinct invoice_no) as total_orders,
    count(distinct customer_id) as total_customers
from "online_retail_dw"."analytics"."stg_online_retail"
where country is not null
group by country
  );
  