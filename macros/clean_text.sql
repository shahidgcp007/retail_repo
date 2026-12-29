{% macro clean_text(column_name) %}

    TRIM(
        REGEXP_REPLACE(
            {{ column_name }},
            '[^a-zA-Z0-9 ]',
            ''
        )
    )

{% endmacro %}