{{
    config(
        materialized='incremental',
        unique_key= "order_id",
    )
}}


select 
    order_id,
    customer_id,
    order_date,
    amount,
    status
from  {{ ref ("raw_orders")}}

{% if is_incremental() %}

WHERE order_date >= (select max(order_date) from  {{this}})

{% endif %}