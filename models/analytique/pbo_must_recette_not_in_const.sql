SELECT * FROM {{ ref('pbo_gor_in_non_recette') }}
WHERE pbo NOT IN(
    SELECT pbo FROM {{ ref('fact_const') }}
)

