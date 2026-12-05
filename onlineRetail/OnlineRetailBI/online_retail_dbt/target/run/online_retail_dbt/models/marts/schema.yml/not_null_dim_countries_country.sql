
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select country
from "online_retail_dw"."analytics"."dim_countries"
where country is null



  
  
      
    ) dbt_internal_test