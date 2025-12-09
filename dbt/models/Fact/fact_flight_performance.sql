{{ config(materialized='table', schema='Data_Mart') }}

with base as (
    select
        -- 🔹 Fact surrogate key
        SEQ8() as fact_pk,

        -- 🔹 تعريف الرحلة
        f.op_carrier_fl_num as flight_number,

        -- 🔹 مفاتيح الأبعاد (FKs)
        dt.date_sk,
        t_dep.time_sk as dep_time_fk,
        t_arr.time_sk as arr_time_fk,
        a_origin.airport_id as origin_fk,
        a_dest.airport_id as dest_fk,
        c.carrier_id as company_fk,
        fc.cancellation_id as cancel_fk,

        -- 🔹 المقاييس الأساسية
        f.crs_dep_time,
        f.dep_delay,
        f.crs_arr_time,
        f.arr_delay,
        f.diverted,
        f.distance,
        f.air_time,
        f.carrier_delay,
        f.weather_delay,
        f.nas_delay,
        f.security_delay,
        f.late_aircraft_delay,

        -- 🕐 الوقت المستعاد في الجو 
        case 
            when f.dep_delay is not null and f.arr_delay is not null then f.dep_delay - f.arr_delay
            else null
        end as time_recovered_in_air,

        -- ✈️ سرعة الطائرة بالميل/الساعة 
        case 
            when f.air_time > 0 then round(f.distance / (f.air_time / 60.0), 2)
            else null
        end as speed_mph,

        -- ❓ التأخير غير المعروف 
        case 
            when f.arr_delay - (
                f.carrier_delay + f.weather_delay + f.nas_delay + f.security_delay + f.late_aircraft_delay
                ) < 0 then 0
            else f.arr_delay - (
                f.carrier_delay + f.weather_delay + f.nas_delay + f.security_delay + f.late_aircraft_delay
            )
        end as unknown_delay


    FROM {{ source('flight_data', 'raw_data') }} f

    -- 🧩 الربط مع Dimensions
    left join {{ ref('dim_time') }} t_dep
        on t_dep.time_sk = f.dep_time
    left join {{ ref('dim_time') }} t_arr
        on t_arr.time_sk = f.arr_time
    left join {{ ref('dim_airport') }} a_origin
        on a_origin.airport_code = f.origin
    left join {{ ref('dim_airport') }} a_dest
        on a_dest.airport_code = f.dest
    left join {{ ref('dim_airlines') }} c
        on c.carrier_code = f.op_unique_carrier
    left join {{ ref('dim_date') }} dt
        on cast(f.fl_date as date) = dt.date_bk
    left join {{ ref('dim_cancellation') }} fc
        on f.cancelled = fc.cancellation_id
)

select *
from base