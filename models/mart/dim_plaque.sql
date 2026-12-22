{{ config(materialized='table') }}

with plaques as (
    select plaque from {{ ref('fact_sonis') }}
    union
    select plaque from {{ ref('fact_gor') }}
),

stats_pbo as (
    select
        plaque,
        count(*)                            as nb_pbo_reseau,
        count(*) filter (where dans_sonis)  as nb_pbo_sonis,
        count(*) filter (where dans_gor)    as nb_pbo_gor
    from {{ ref('dim_pbo') }}
    group by 1
)

select
    p.plaque,
    split_part(p.plaque, '_', 2)            as prefixe_plaque,
    coalesce(s.nb_pbo_reseau, 0)            as nb_pbo_reseau,
    coalesce(s.nb_pbo_sonis, 0)             as nb_pbo_sonis,
    coalesce(s.nb_pbo_gor, 0)               as nb_pbo_gor
from plaques p
left join stats_pbo s on s.plaque = p.plaque