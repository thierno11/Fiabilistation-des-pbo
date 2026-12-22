WITH pbo_recette AS (
    SELECT DISTINCT
        REGEXP_REPLACE(plaque_pbo, '^O_', '') AS plaque_pbo,
        REGEXP_REPLACE(plaque, '^O_', '') AS plaque,
        datederecette
    FROM {{ source("Data", "pbo_recette") }}
    WHERE plaque_pbo IS NOT NULL
    AND NOT (plaque_pbo ~ '_EXT$')
)

SELECT *
FROM pbo_recette