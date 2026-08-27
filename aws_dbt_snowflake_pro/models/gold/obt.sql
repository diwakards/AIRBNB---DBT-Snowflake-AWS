{{
    config(
        materialized = 'table'
    )
}}

{% set config = [
    {
        "table": ref('silver_bookings'),
        "columns": "silver_bookings.BOOKING_ID, silver_bookings.LISTING_ID, silver_bookings.BOOKING_DATE, silver_bookings.TOTAL_AMOUNT, silver_bookings.BOOKING_STATUS, silver_bookings.CREATED_AT as BOOKING_CREATED",
        "alias": "silver_bookings"
    },
    {
        "table": ref('silver_listings'),
        "columns": "silver_listings.PROPERTY_TYPE, silver_listings.ROOM_TYPE, silver_listings.CITY, silver_listings.COUNTRY, silver_listings.ACCOMMODATES, silver_listings.BEDROOMS, silver_listings.BATHROOMS, silver_listings.PRICE_PER_NIGHT, silver_listings.ROOM_TAG, silver_listings.CREATED_AT as LISTING_CREATED",
        "alias": "silver_listings",
        "join_condition": "silver_listings.LISTING_ID = silver_bookings.LISTING_ID"
    },
    {
        "table": ref('silver_hosts'),
        "columns": "silver_hosts.HOST_ID, silver_hosts.HOST_NAME, silver_hosts.HOST_SINCE, silver_hosts.IS_SUPERHOST, silver_hosts.RESPONSE_TAG, silver_hosts.CREATED_AT as HOST_CREATED",
        "alias": "silver_hosts",
        "join_condition": "silver_hosts.HOST_ID = silver_listings.HOST_ID"
    }
] %}

select
    {% for configs in config %}
        {{ configs.columns }}
        {% if not loop.last %},{% endif %}
    {% endfor %}
from
    {% for configs in config %}
        {% if loop.first %}
            {{ configs["table"] }} as {{ configs["alias"] }}
        {% else %}
            left join {{ configs["table"] }} as {{ configs["alias"] }}
                on {{ configs["join_condition"] }}
        {% endif %}
    {% endfor %}

