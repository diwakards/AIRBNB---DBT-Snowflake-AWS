
    {{
      config(
        materialized = 'table',
        unique_key = 'HOST_ID'
        )
    }}

select
HOST_ID,
replace(HOST_NAME,' ','_') as HOST_NAME,
HOST_SINCE,
{{super('IS_SUPERHOST')}} as IS_SUPERHOST,
{{response('RESPONSE_RATE')}} as RESPONSE_TAG,
CREATED_AT
from
{{ ref('hosts') }}