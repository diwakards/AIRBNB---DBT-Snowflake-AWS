select 
    1
from {{ source('STAGING', 'BOOKINGS') }}
where BOOKING_AMOUNT < 200
