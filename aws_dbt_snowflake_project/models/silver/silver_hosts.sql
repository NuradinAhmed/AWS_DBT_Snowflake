{{ config(materialized='incremental', 
unique_key='HOST_ID') }}


SELECT 
    HOST_ID,
REPLACE(HOST_NAME, ' ', '_') AS HOST_NAME,
   HOST_SINCE As HOST_SINCE,
   Is_SUPERHOST As IS_SUPERHOST,
   Response_rate As Response_rate,
   CASE
        WHEN Response_rate > 95 THEN 'Excellent'
        WHEN Response_rate > 80 THEN 'Good'
        WHEN Response_rate > 60THEN 'FAIR'
        ELSE 'Poor'
    END AS RESPONSE_RATE_QUALITY,
    CREATED_AT AS CREATED_AT
   
FROM
    {{ ref('bronze_hosts' )}}