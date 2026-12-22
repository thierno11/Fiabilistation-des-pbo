
{{ config(materialized='table') }}

with pbo_good AS (
    SELECT pbo,plaque,date_recette
    FROM {{ ref('pbo_good_model') }}
),

pbo_normalize AS (
    SELECT pbo,plaque,date_recette
    FROM {{ ref('recette_normalize') }}
    WHERE 
        pbo ~ '{{ var("regex_cp") }}'
            OR pbo ~ '{{ var("regex_meb") }}'
            OR pbo ~ '{{ var("regex_pbo") }}'
            OR pbo ~ '{{ var("regex_t") }}'
),

all_recette AS (
    SELECT *
    FROM pbo_good
    UNION
    SELECT * 
    FROM pbo_normalize
),

plaque_normalize AS (
    SELECT 
        pbo,
        REGEXP_REPLACE(plaque,'^([A-Z0-9]+)[\W]([A-Z0-9]+)','\1_\2') as plaque,
        date_recette

    FROM all_recette

),

all_recette_without_duplicated_pbo AS (
    SELECT * FROM (
        SELECT *, ROW_NUMBER() OVER(
            PARTITION BY pbo
            ORDER BY date_recette DESC
        ) 
        FROM plaque_normalize
    )
    WHERE row_number = 1
)

SELECT 
    pbo,plaque,date_recette
FROM all_recette_without_duplicated_pbo