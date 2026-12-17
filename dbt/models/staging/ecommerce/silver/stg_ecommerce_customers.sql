select *,
{{ is_eu('country') }} AS is_european

from {{ ref ('raw_customers')}}