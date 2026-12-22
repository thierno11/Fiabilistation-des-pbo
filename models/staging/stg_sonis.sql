select
    upper(trim(pbo))  as pbo,
    upper(trim(plaque))      as plaque,
    date_recette::date      as date_recette
from {{ ref('all_recette_good_normalize') }}