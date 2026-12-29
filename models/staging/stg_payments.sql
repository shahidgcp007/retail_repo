with source as (
    select * from {{ source('retail', 'raw_payments') }}
)

select
    payment_id,
    order_id,
    {{ clean_text('payment_method') }} as payment_method,
    cast(amount as numeric(12,2))      as payment_amount,
    {{ clean_text('payment_status') }} as payment_status,
    cast(paid_at as timestamp)         as paid_at
from source