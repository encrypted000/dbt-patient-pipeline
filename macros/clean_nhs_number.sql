{% macro clean_nhs_number(column_name) %}
    regexp_replace({{ column_name }}, '\s+', '', 'g')
{% endmacro %}