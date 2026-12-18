select 
customer_id,
email,
country,
dbt_valid_from as valid_from,
dbt_valid_to as valid_to,
dbt_scd_id 

from {{ ref('customers_snapshot') }}