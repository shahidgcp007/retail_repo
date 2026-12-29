with source as (
    select * from {{ source('retail', 'raw_products') }}
)

select
    product_id,
    product_name,
    category,
    cast(unit_price as numeric(10,2)) as list_price,
    cast(unit_cost as numeric(10,2))  as unit_cost,
    cast(updated_at as timestamp)     as updated_at
from source