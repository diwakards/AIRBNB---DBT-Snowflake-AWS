{{
    config(
        materialized = 'ephemeral'
    )
}}

with listings as (
    select distinct 
        LISTING_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        CITY,
        COUNTRY,
        ROOM_TAG,
        LISTING_CREATED
    from {{ ref('obt') }}
)

select * from listings
