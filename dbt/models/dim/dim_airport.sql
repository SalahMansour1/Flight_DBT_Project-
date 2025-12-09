{{ config(materialized='table', schema='Data_Mart') }}

WITH raw_data AS (
    SELECT
        origin AS airport_code,
        origin_city_name AS city_name,
        origin_state_nm AS state_name
    FROM {{ source('flight_data', 'raw_data') }}

    UNION 

    SELECT
        dest AS airport_code,
        dest_city_name AS city_name,
        dest_state_nm AS state_name
    FROM {{ source('flight_data', 'raw_data') }}

)

SELECT 
    ROW_NUMBER() OVER (ORDER BY airport_code) AS airport_id,
    airport_code,
    city_name,
    state_name
FROM raw_data


