{{ config(materialized='table') }}

WITH pbo_non_recette1 AS (
    SELECT
        "ID",
        "ID_NODE",
        "LOCATION",
        "NODENAME",
        "NODENAME_CORRIGE",
        "STATUT PBO",
        "DATE DE RECETTE"
    FROM {{ ref('non_recette') }} 
    WHERE NOT ("NODENAME_CORRIGE"  ~ '_EXT$')
),

pbo_non_recette2 AS (
    SELECT
        "ID",
        "ID_NODE",
        "LOCATION",
        "NODENAME",
        "NODENAME_CORRIGE",
        "STATUT PBO",
        "DATE DE RECETTE"
    FROM {{ ref('non_recette1') }}
    WHERE NOT ("NODENAME_CORRIGE"  ~ '_EXT$')
),

pbo_non_recette AS (
    SELECT * FROM pbo_non_recette1

    UNION ALL

    SELECT * FROM pbo_non_recette2
)

SELECT
    "ID" AS id,
    "ID_NODE" AS id_node,
    "LOCATION" AS location,
    TRIM("NODENAME") AS nodename,
    TRIM("NODENAME_CORRIGE") AS pbo,
    "STATUT PBO" AS statut_pbo,
    "DATE DE RECETTE" AS date_recette

FROM pbo_non_recette 
WHERE NOT( "NODENAME_CORRIGE" ~ '_EXT$')
