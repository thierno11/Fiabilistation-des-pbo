{{ config(materialized="table") }}

WITH distinct_pbo AS (
    SELECT *
    FROM (
        SELECT
            *,
            ROW_NUMBER() OVER (
                PARTITION BY pbo
                ORDER BY date_recette DESC NULLS LAST
            ) AS nr
        FROM {{ ref('stg_gor') }}
    ) AS ranked
    WHERE nr = 1
)

SELECT
    pbo,
    plaque,
    date_recette,
    install_date
FROM distinct_pbo