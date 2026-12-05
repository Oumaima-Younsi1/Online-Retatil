
  
    

  create  table "online_retail_dw"."analytics"."dim_customers__dbt_tmp"
  
  
    as
  
  (
    

select
    customer_id,
    min(country) as country
from "online_retail_dw"."analytics"."stg_online_retail"
where customer_id is not null
group by customer_id
  );
  