{{ config(materialized='table', schema='Data_Mart') }}

with dates as (
    select
        dateadd(day, seq4(), '2024-01-01') as full_date
    from table(generator(rowcount => 366))  -- 366 يوم في السنة الكبيسة 2024
)

select
    to_char(full_date, 'YYYYMMDD')::int as date_sk,
    full_date as date_bk,
    extract(year from full_date) as year,
    extract(quarter from full_date) as quarter,
    extract(month from full_date) as month,
    to_char(full_date, 'Month') as month_name,
    extract(week from full_date) as week,
    extract(day from full_date) as day,
    to_char(full_date, 'Day') as day_name
from dates
order by full_date