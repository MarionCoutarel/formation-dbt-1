select
    item_id,
    order_id,
    product_id,
    quantity,
    unit_price
from {{ source ('ecommerce', 'order_items') }}