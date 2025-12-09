{{ config(materialized='table', schema='Data_Mart') }}

with times as (
    -- توليد كل دقيقة في اليوم (0 إلى 1439)
    select
        seq4() as minute_of_day
    from table(generator(rowcount => 1440))
)

select
    -- surrogate key HHMM
    lpad(floor(minute_of_day / 60) * 100 + mod(minute_of_day, 60), 4, '0')::int as time_sk,

    floor(minute_of_day / 60) as hour,
    mod(minute_of_day, 60) as minute,
    0 as second,

    -- الوقت كـ time
    time_from_parts(floor(minute_of_day / 60), mod(minute_of_day, 60), 0) as time_bk,

    to_char(time_from_parts(floor(minute_of_day / 60), mod(minute_of_day, 60), 0), 'HH24:MI') as time_label,

    case 
        when floor(minute_of_day / 60) between 0 and 5 then 'Night'
        when floor(minute_of_day / 60) between 6 and 11 then 'Morning'
        when floor(minute_of_day / 60) between 12 and 17 then 'Afternoon'
        else 'Evening'
    end as period_name

from times
order by time_bk
