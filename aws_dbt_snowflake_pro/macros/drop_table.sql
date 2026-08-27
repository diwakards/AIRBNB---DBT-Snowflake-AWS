{% macro drop_table(table_name) %}
    {% set query %}
        drop table if exists {{ table_name }};
    {% endset %}
    {% do run_query(query) %}
    {{ log("Dropped table " ~ table_name, info=True) }}
{% endmacro %}
