with source as (
    select * from {{ source('retail', 'raw_customers') }}
)

select
    customer_id,
    trim(first_name) as first_name,
    trim(last_name)  as last_name,
    {{ clean_text('email') }} as email,
    city,
    state,
    TRY_TO_TIMESTAMP_NTZ(TO_VARCHAR(created_at),'DD-MM-YYYY HH24:MI') AS created_at,
    TRY_TO_TIMESTAMP_NTZ(TO_VARCHAR(updated_at),'DD-MM-YYYY HH24:MI') AS updated_at
from source
