
SELECT pbo FROM {{ ref('pbo_gor_in_non_recette') }}
INTERSECT 
SELECT pbo FROM {{ ref('fact_const') }}