select
    DATE_TRUNC('month', order_date)::date AS month_date,
    product_id,
    unit_price,
    sum(quantity) as monthly_quantity_item_price,
    count(distinct(o.order_id)) as nb_order
from {{ ref('stg_ecommerce_orders')}} as o
left join {{ ref('stg_ecommerce_order_item')}} as oi
on o.order_id = oi.order_id
where o.status in ('paid','shipped')
group by 1,2,3