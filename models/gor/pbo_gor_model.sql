
WITH 
    pbo_gor AS (
        SELECT DISTINCT*
        FROM {{ source("Data","gor") }}
        WHERE plaque_pbo IS NOT NULL
    )

SELECT * FROM pbo_gor