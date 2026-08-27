{{
    config(
        materialized = 'table',
        unique_key = 'BOOKING_ID'
    )
}}

select
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ multiply('NIGHTS_BOOKED', 'BOOKING_AMOUNT', 2) }} + CLEANING_FEE + SERVICE_FEE as TOTAL_AMOUNT,
    BOOKING_STATUS,
    CREATED_AT
from {{ ref('bookings') }}

