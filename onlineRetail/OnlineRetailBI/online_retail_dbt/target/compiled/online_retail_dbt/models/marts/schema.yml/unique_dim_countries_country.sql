
    
    

select
    country as unique_field,
    count(*) as n_records

from "online_retail_dw"."analytics"."dim_countries"
where country is not null
group by country
having count(*) > 1


