with source as (
    select * from {{ source('retail', 'raw_orders') }}
)

select
    order_id,
    customer_id,
    store_id,
    cast(order_date as timestamp) as ordered_at,
    cast(order_date as date)      as order_date,
    {{ clean_text('status') }}    as order_status,
    cast(updated_at as timestamp) as updated_at
from source