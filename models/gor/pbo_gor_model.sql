WITH pbo_gor AS (
    SELECT DISTINCT
        REGEXP_REPLACE(plaque_pbo, '^O_', '') AS pbo,
        date_recette,
        install_date,
        REGEXP_REPLACE(network_zone, '^O_', '') AS plaque
    FROM {{ source("Data", "gor") }}
    WHERE plaque_pbo IS NOT NULL
)

SELECT *
FROM pbo_gor