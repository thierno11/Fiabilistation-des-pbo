WITH z_stat_ftth AS(

    SELECT 
        REGEXP_REPLACE("PLAQUE",'^O_','') AS plaque,
        "LIBELLE_EQPT" AS libelle_equipement
    FROM {{ ref('z_stat_eb_ftth1') }}
),

z_stat_with_plaque_not_good AS (
    SELECT 
        CONCAT(plaque,REGEXP_REPLACE(libelle_equipement,'(^[A-Z0-9]+-PBO[1-9][0-9]*)_([A-Z0-9]+)_7','_\2')) AS plaque,
        libelle_equipement
    FROM z_stat_ftth
    WHERE NOT(
        plaque ~ '[A-Z0-9]+_[A-Z0-9]+'
    )

),



z_stat_with_plaque_good AS (
    SELECT plaque,libelle_equipement
    FROM z_stat_ftth
    WHERE 
        plaque ~ '^[A-Z0-9]+_[A-Z0-9]+'
),

all_z_stat AS (
    SELECT * FROM z_stat_with_plaque_good
    UNION
    SELECT * FROM z_stat_with_plaque_not_good
)


SELECT plaque,CONCAT(plaque,'_',libelle_equipement) AS pbo FROM all_z_stat