select
    month_date,
    product_id,
    sum(nb_order) as nb_order,
    sum(monthly_quantity_item_price) as montly_quantity,
    sum(monthly_quantity_item_price * unit_price) as product_revenue
from {{ ref('stg_sales_per_item_per_month')}}
group by 1,2
order by 3 desc
limit 10