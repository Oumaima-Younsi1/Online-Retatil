
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select invoice_no
from "online_retail_dw"."analytics"."fact_sales"
where invoice_no is null



  
  
      
    ) dbt_internal_test