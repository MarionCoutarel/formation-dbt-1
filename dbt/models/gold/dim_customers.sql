select 
customer_id,
signup_date,
is_european
from {{ ref('stg_ecommerce_customers')}}