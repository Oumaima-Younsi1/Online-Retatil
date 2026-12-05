
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    country as unique_field,
    count(*) as n_records

from "online_retail_dw"."analytics"."dim_countries"
where country is not null
group by country
having count(*) > 1



  
  
      
    ) dbt_internal_test