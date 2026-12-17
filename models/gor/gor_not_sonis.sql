WITH pbo_not_sonis_recette AS (
    SELECT DISTINCT
        REGEXP_REPLACE("PBO", '^O_', '') AS pbo
    FROM {{ ref("pbo_not_sonis") }}
    WHERE "PBO" IS NOT NULL
)

SELECT *
FROM pbo_not_sonis_recette