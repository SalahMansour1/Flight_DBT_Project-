{{ config(materialized='table', schema='Data_Mart') }}

SELECT 1 AS carrier_id, 'MQ' AS carrier_code, 'Envoy Air' AS carrier_name
UNION ALL
SELECT 2, '9E', 'Endeavor Air'
UNION ALL
SELECT 3, 'WN', 'Southwest Airlines'
UNION ALL
SELECT 4, 'OO', 'SkyWest Airlines'
UNION ALL
SELECT 5, 'DL', 'Delta Air Lines'
UNION ALL
SELECT 6, 'OH', 'PSA Airlines'
UNION ALL
SELECT 7, 'HA', 'Hawaiian Airlines'
UNION ALL
SELECT 8, 'G4', 'Allegiant Air'
UNION ALL
SELECT 9, 'B6', 'JetBlue Airways'
UNION ALL
SELECT 10, 'F9', 'Frontier Airlines'
UNION ALL
SELECT 11, 'YX', 'Midwest Airlines'
UNION ALL
SELECT 12, 'UA', 'United Airlines'
UNION ALL
SELECT 13, 'NK', 'Spirit Airlines'
UNION ALL
SELECT 14, 'AA', 'American Airlines'
UNION ALL
SELECT 15, 'AS', 'Alaska Airlines'
