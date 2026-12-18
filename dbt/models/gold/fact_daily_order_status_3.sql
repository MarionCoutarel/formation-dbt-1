{%- set orderstatus = dbt_utils.get_column_values(
table=ref('raw_orders'),
column='status'
) -%}

SELECT
o.order_date,
COUNT(DISTINCT o.order_id) as total_amount,
{% for status in orderstatus %}
COUNT(DISTINCT CASE WHEN o.status = '{{status}}' then o.order_id end) as {{status}}_amount{%- if not loop.last %},{% endif -%}
{% endfor %}
FROM {{ ref('stg_ecommerce_orders') }} as o
GROUP BY o.order_date