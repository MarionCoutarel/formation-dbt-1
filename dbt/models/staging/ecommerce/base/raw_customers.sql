select *
from {{ source ('ecomerce', 'customers') }}