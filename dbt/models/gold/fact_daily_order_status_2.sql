{% set statuts = ['paid', 'cancelled', 'shipped', 'refunded', 'created'] %}


SELECT
    order_date,
    {% for statut in statuts %}
    COUNT(DISTINCT CASE
                        WHEN status = '{{ statut }}'
                        THEN order_id
                        END) AS nb_{{ statut }}_orders
    {% if not loop.last %},{% endif %} -- pour ne pas avoir de , trainante

    {% endfor %},
    count(distinct(order_id)) as commande_tot

FROM {{ ref('stg_ecommerce_orders') }}


GROUP BY order_date
ORDER BY order_date