{% macro categorise_egfr(column_name) %}
    case
        when {{ column_name }} >= 60 then 'G1-G2: Normal to Mildly Decreased'
        when {{ column_name }} >= 45 then 'G3a: Mildly to Moderately Decreased'
        when {{ column_name }} >= 30 then 'G3b: Moderately to Severely Decreased'
        when {{ column_name }} >= 15 then 'G4: Severely Decreased'
        when {{ column_name }} < 15  then 'G5: Kidney Failure'
        else 'Unknown'
    end
{% endmacro %}