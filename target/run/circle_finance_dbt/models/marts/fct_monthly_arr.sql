
  
    
    

    create  table
      "circle_finance"."main"."fct_monthly_arr__dbt_tmp"
  
    as (
      

with monthly_revenue as (
    select
        date,
        date_trunc('month', date) as month_start,
        sum(amount) as monthly_revenue
    from "circle_finance"."main"."stg_revenue"
    group by date, month_start
)

select
    month_start,
    monthly_revenue,
    monthly_revenue * 12 as arr
from monthly_revenue
order by month_start
    );
  
  