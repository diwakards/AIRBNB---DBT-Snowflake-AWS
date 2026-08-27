{{
    config(
        materialized = 'table'
    )
}}

{% set config = [
    {
        "table": ref('obt'),
        "columns": "GOLD_OBT.BOOKING_ID, GOLD_OBT.LISTING_ID, GOLD_OBT.HOST_ID, GOLD_OBT.TOTAL_AMOUNT, GOLD_OBT.ACCOMMODATES, GOLD_OBT.BEDROOMS, GOLD_OBT.BATHROOMS, GOLD_OBT.PRICE_PER_NIGHT, GOLD_OBT.BOOKING_DATE, GOLD_OBT.BOOKING_STATUS",
        "alias": "GOLD_OBT"
    },
    {
        "table": ref('dim_listings'),
        "columns": "",
        "alias": "dim_listings",
        "join_condition": "dim_listings.LISTING_ID = GOLD_OBT.LISTING_ID"
    },
    {
        "table": ref('dim_hosts'),
        "columns": "",
        "alias": "dim_hosts",
        "join_condition": "dim_hosts.HOST_ID = GOLD_OBT.HOST_ID"
    }
] %}

select
    {{ config[0]['columns'] }}
from
    {% for configs in config %}
        {% if loop.first %}
            {{ configs["table"] }} as {{ configs["alias"] }}
        {% else %}
            left join {{ configs["table"] }} as {{ configs["alias"] }}
                on {{ configs["join_condition"] }}
        {% endif %}
    {% endfor %}
