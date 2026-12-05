
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select stock_code
from "online_retail_dw"."analytics"."dim_products"
where stock_code is null



  
  
      
    ) dbt_internal_test