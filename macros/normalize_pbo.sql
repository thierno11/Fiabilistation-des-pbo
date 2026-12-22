{%  macro normalize_pbo(expression) %}
 
{{ 
    return (
        adapter.dispatch("normalize_pbo","fiabilistation")
        (expression)
    ) 
}}

{% endmacro %}


{% macro postgres__normalize_pbo(expression) %}

    {% set pbo = expression %}
    {% set pbo = "regexp_replace(" ~ pbo ~
    ", '^([A-Z0-9]+_[A-Z0-9]+)-P-?B?O?([0-9]+)_.*$', '\\1_PBO\\2', 'g')" %}
    {# Nettoyage général #}
    {% set pbo = "replace(" ~ pbo ~ ", '\"', '')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", '\\s+', '', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", '[_\\W]+(?=CP|MEB|PBO)', '_', 'g')" %}
    {% set pbo = "replace(" ~ pbo ~ ", 'À', '-')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", '-{2,}', '-', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", '[()]', '', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", '\\\\', '/', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", '^([A-Z0-9]+_[A-Z0-9]+)-P-?B?O?([0-9]+)_.*$','\\1_PBO\\2', 'g')" %}
    {% set pbo = add_cp(pbo) %}
    {% set pbo = normalize_plaque(pbo) %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", 'ACAD', 'ACA', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", 'MBAO', 'MBW', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", 'HANN', 'HAN', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", 'NDAM', 'NDA', 'g')" %}
    {% set pbo = "regexp_replace(" ~ pbo ~ ", '[_-]?(OODN|ODN)', '', 'g')" %}


    {# Application du formatage selon la nomenclature #}
    {% set cp = format_cp(pbo) %}
    {% set meb = format_meb(pbo) %}
    {% set pbo_format = format_pbo(pbo) %}
    {% set t = format_t(pbo) %}

    {% set result = "CASE
        WHEN " ~ pbo ~ " LIKE '%CP%'
            THEN " ~ cp ~ "
        WHEN " ~ pbo ~ " LIKE '%MEB%'
            THEN " ~ meb ~ "
        WHEN " ~ pbo ~ " LIKE '%PBO%'
            THEN " ~ pbo_format ~ "
        WHEN " ~ pbo ~ " LIKE '%_T%'
            THEN " ~ t ~ "
        ELSE " ~ pbo ~ "
    END" %}

    {{ return("CASE WHEN " ~ expression ~ " IS NULL THEN NULL ELSE " ~ result ~ " END") }}

{% endmacro %}




