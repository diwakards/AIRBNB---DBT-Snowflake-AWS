{% macro super(col) %}
case
    when {{ col }} = 'false' then 'NO'
    when {{ col }} = 'true' then 'YES'
    else 'NO'
end
{% endmacro %}