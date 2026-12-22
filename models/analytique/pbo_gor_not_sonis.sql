WITH pbo_sonis AS (
    SELECT DISTINCT pbo
    FROM {{ ref('fact_sonis') }}
),

pbo_gor AS (
    SELECT DISTINCT pbo
    FROM {{ ref('fact_gor') }}
),

pbo_gor_not_sonis AS (
    SELECT g.pbo
    FROM pbo_gor g
    WHERE NOT EXISTS (
        SELECT 1
        FROM pbo_sonis s
        WHERE s.pbo = g.pbo
    )
)

SELECT *
FROM pbo_gor_not_sonis