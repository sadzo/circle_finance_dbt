select
    date,
    customer_id,
    amount,
    extract(year from date) as year,
    extract(month from date) as month
from "circle_finance"."main"."revenue"