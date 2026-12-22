{{ config(materialized="table") }}

WITH distinct_pbo AS (

    SELECT *
    FROM (
        SELECT
            *,
            ROW_NUMBER() OVER (
                PARTITION BY pbo
                ORDER BY date_recette DESC NULLS LAST
            ) AS rn
        FROM {{ ref('stg_sonis') }}
    ) AS ranked
    WHERE rn = 1
)

SELECT
    pbo,
    plaque,
    date_recette
FROM distinct_pbo