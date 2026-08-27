{{
    config(
        materialized = 'ephemeral'
    )
}}

with hosts as (
    select distinct
        HOST_ID,
        HOST_NAME,
        HOST_SINCE,
        IS_SUPERHOST,
        RESPONSE_TAG,
        HOST_CREATED
    from {{ ref('obt') }}
)

select * from hosts

