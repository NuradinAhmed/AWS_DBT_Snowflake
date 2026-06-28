{% set config = [
    {
        "table": "AIRBNB.BRONZE.BRONZE_BOOKINGS",
        "columns": "*",
        "alias": "bronze_bookings"
    },
    {
        "table": "AIRBNB.BRONZE.BRONZE_LISTINGS",
        "columns": "bronze_listings.host_id, bronze_listings.property_type, bronze_listings.room_type, bronze_listings.city",
        "alias": "bronze_listings",
        "join_condition": "bronze_bookings.listing_id = bronze_listings.listing_id"
    },
    {
        "table": "AIRBNB.BRONZE.HOSTS",
        "columns": "bronze_hosts.host_name, bronze_hosts.host_since, bronze_hosts.is_superhost, bronze_hosts.response_rate",
        "alias": "bronze_hosts",
        "join_condition": "bronze_listings.host_id = bronze_hosts.host_id"
    }
] %}

SELECT 1 AS dummy