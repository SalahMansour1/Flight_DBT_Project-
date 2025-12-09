
{{ config(materialized='table', schema='Data_Mart') }}

SELECT 1 AS cancellation_id, 'A' AS cancellation_code, 'Carrier Issue' AS cancellation_reason
UNION ALL
SELECT 2, 'B', 'Weather'
UNION ALL
SELECT 3, 'C', 'NAS Delay' 
UNION ALL
SELECT 4, 'D', 'Security'
UNION ALL
SELECT 0, 'F', 'No Cancel'
