{% macro is_eu(col) %}

    CASE
        WHEN {{ col }} IN ('FR', 'DE', 'ES', 'IT', 'NL', 'BE', 'CH')
        THEN TRUE
        ELSE FALSE
    END

{% endmacro %}