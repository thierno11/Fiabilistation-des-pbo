SELECT pbo
FROM {{ ref('pbo_gor_not_sonis') }}

INTERSECT

SELECT pbo
FROM {{ ref('all_non_recette_good_normalize') }}