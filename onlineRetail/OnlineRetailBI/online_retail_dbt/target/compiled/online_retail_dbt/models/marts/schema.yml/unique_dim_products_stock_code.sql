
    
    

select
    stock_code as unique_field,
    count(*) as n_records

from "online_retail_dw"."analytics"."dim_products"
where stock_code is not null
group by stock_code
having count(*) > 1


