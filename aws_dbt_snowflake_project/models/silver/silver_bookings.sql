{{ config(
    materialized='incremental',
    unique_key='BOOKING_ID'
)}}

SELECT 
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ multiply('NIGHTS_BOOKED', 'BOOKING_AMOUNT', 2) }} +  SERVICE_FEE AS Total_Amount,
    Cleaning_Fee,
    CREATED_AT
FROM {{ ref('bronze_bookings' )}}
