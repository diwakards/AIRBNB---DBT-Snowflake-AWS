{% macro response(col) %}
case 
when {{col}} > 95 then 'Super'
when {{col}} >80 then 'Very good'
when {{col}} >60 then 'Good'
when {{col}} >40 then 'Average'
else 'Poor'
end
{%endmacro%}