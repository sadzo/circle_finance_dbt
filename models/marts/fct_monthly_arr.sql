{{ config(materialized='table') }}

with monthly_revenue as (
    select
        date,
        date_trunc('month', date) as month_start,
        sum(amount) as monthly_revenue
    from {{ ref('stg_revenue') }}
    group by date, month_start
)

select
    month_start,
    monthly_revenue,
    monthly_revenue * 12 as arr
from monthly_revenue
order by month_start
