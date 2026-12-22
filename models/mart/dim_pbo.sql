{{ config(materialized='table') }}

with sonis as (
    select pbo, max(plaque) as plaque
    from {{ ref('fact_sonis') }}
    group by 1
),
gor as (
    select pbo, max(plaque) as plaque
    from {{ ref('fact_gor') }}
    group by 1
),
cles as (
    select pbo from sonis
    union
    select pbo from gor
)

select
    c.pbo,
    coalesce(
        s.plaque, g.plaque,
        substring(c.pbo from '^(O_[A-Z0-9]+_[A-Z0-9]+)')
    )                                   as plaque,
    (s.pbo is not null)          as dans_sonis,
    (g.pbo is not null)          as dans_gor,
    case
        when s.pbo is not null and g.pbo is not null then 'SONIS + GOR'
        when s.pbo is not null then 'SONIS seulement'
        else 'GOR seulement'
    end                                 as categorie
from cles c
left join sonis s on s.pbo = c.pbo
left join gor   g on g.pbo = c.pbo