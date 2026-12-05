
  
    

  create  table "online_retail_dw"."analytics"."dim_date__dbt_tmp"
  
  
    as
  
  (
    

with dates as (

    select distinct
        invoice_date::date as date_day
    from "online_retail_dw"."analytics"."stg_online_retail"
    where invoice_date is not null

)

select
    date_day,
    extract(year from date_day)::integer as year,
    extract(month from date_day)::integer as month_number,
    to_char(date_day, 'Month') as month_name,
    extract(quarter from date_day)::integer as quarter_number,
    extract(day from date_day)::integer as day_number,
    to_char(date_day, 'Day') as day_name,
    to_char(date_day, 'YYYY-MM') as year_month
from dates
  );
  