select 
order_date,
count(distinct(CASE WHEN status = 'paid' then order_id else null end)) as nb_paid_orders,
count(distinct(CASE WHEN status = 'cancelled' then order_id else null end)) as nb_cancelled_orders,
count(distinct(CASE WHEN status = 'shipped' then order_id else null end)) as nb_shipped_orders,
count(distinct(CASE WHEN status = 'refunded' then order_id else null end)) as nb_refunded_orders,
count(distinct(CASE WHEN status = 'created' then order_id else null end)) as nb_created_orders
from {{ ref('stg_ecommerce_orders')}}
GROUP BY order_date
ORDER BY order_date