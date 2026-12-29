with source as (
    select * from {{ source('retail', 'raw_order_items') }}
)

select
    order_item_id,
    order_id,
    product_id,
    quantity,
    cast(unit_price as numeric(10,2)) as unit_price,
    discount_pct
from source