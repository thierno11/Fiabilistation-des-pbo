WITH pbo_recette AS (
    SELECT DISTINCT
        REGEXP_REPLACE(plaque_pbo, '^O_', '') AS plaque_pbo
    FROM {{ source("Data", "pbo_recette") }}
    WHERE plaque_pbo IS NOT NULL
)

SELECT *
FROM pbo_recette