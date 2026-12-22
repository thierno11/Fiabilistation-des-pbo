WITH const_fibre AS (

    SELECT 
        TRIM(REGEXP_REPLACE("ZONE_RS", '^O_','')) as plaque,
        TRIM("FO_LIBELLE_EQPT_1_AV") as numero_pbo
    FROM {{ ref("z_const_fibre") }}
    WHERE "ZONE_RS" IS NOT NULL 
    AND "FO_LIBELLE_EQPT_1_AV" IS NOT NULL
),

const_fibre_witout_duplicate AS (
    SELECT DISTINCT * 
    FROM const_fibre
),

creation_pbo AS (
    SELECT plaque,
    CONCAT(plaque,'_',numero_pbo) AS pbo
    FROM const_fibre_witout_duplicate
)

SELECT * FROM creation_pbo


