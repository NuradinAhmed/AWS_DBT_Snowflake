{{ config(
    materialized='incremental',
    unique_key='LISTING_ID'
) }}

SELECT
    LISTING_ID,
    HOST_ID,
    PROPERTY_TYPE,
    ROOM_TYPE,
    CITY
FROM {{ ref('bronze_listings') }}