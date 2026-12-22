{{ config(materialized='table') }}

with dates_faits as (
    select date_recette as d from {{ ref('fact_sonis') }}
    union all
    select date_recette from {{ ref('fact_gor') }}
    union all
    select install_date from {{ ref('fact_gor') }}
),

bornes as (
    select
        date_trunc('year', min(d))                                as debut,
        date_trunc('year', max(d)) + interval '1 year - 1 day'    as fin
    from dates_faits
    where d is not null
),

calendrier as (
    select generate_series(b.debut, b.fin, interval '1 day')::date as date
    from bornes b
)

select
    date,
    extract(year  from date)::int                                 as annee,
    extract(month from date)::int                                 as mois,
    (array['janvier','février','mars','avril','mai','juin','juillet',
           'août','septembre','octobre','novembre','décembre'])
        [extract(month from date)::int]                           as nom_mois,
    to_char(date, 'YYYY-MM')                                      as annee_mois,
    extract(quarter from date)::int                               as trimestre,
    extract(week from date)::int                                  as semaine_iso,
    extract(isodow from date)::int                                as jour_semaine,
    (array['lundi','mardi','mercredi','jeudi','vendredi','samedi','dimanche'])
        [extract(isodow from date)::int]                          as nom_jour
from calendrier