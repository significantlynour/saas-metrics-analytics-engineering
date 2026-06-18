{% macro months_between(start_date, end_date) %}
  date_diff('month', {{ start_date }}, {{ end_date }})
{% endmacro %}
