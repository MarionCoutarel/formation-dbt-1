{% macro is_eu_2(col) %}

    {% set pays = var('european_countries') %}

    CASE
        WHEN {{ col }} IN (
            {% for pays_code in pays %}
                '{{ pays_code }}'{% if not loop.last %},{% endif %}
            {% endfor %}
        )
        THEN TRUE
        ELSE FALSE
    END

{% endmacro %}
