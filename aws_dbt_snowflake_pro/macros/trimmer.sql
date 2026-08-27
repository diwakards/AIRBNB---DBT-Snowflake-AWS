{% macro trimmer(col)%}
   trim(upper({{col}}))
{%endmacro%}