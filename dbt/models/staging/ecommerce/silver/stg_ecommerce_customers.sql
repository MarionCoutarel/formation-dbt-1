select *,
{{ is_eu('country') }} AS is_european,
{{ is_eu_2('country')}} AS is_european_2

from {{ ref ('raw_customers')}}