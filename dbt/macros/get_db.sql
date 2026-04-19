{% macro get_db(db_name) %}
    {%- set env = target.name | lower -%}

    {%- if env == 'prod' -%}
        {{ db_name }}
    {%- else -%}
        {{ db_name ~ '_' ~ env }}
    {%- endif -%}
{% endmacro %}