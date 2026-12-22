select
    upper(trim(pbo))     as pbo,
    upper(trim(plaque))   as plaque,
    date_recette::date          as date_recette,
    install_date::date          as install_date
from {{ ref('pbo_gor_model') }}