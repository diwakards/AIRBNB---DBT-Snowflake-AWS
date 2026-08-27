{{
    config(
        materialized = 'table',
        unique_key = 'LISTING_ID'
    )
}}

select 
LISTING_ID,
HOST_ID,
PROPERTY_TYPE,
ROOM_TYPE,
{{trimmer('ROOM_TYPE')}} as trimmed,
CITY,
COUNTRY,
ACCOMMODATES,
BEDROOMS,
BATHROOMS,
PRICE_PER_NIGHT,
{{tag('PRICE_PER_NIGHT')}} as ROOM_TAG,
CREATED_AT

from {{ ref('listings')}}