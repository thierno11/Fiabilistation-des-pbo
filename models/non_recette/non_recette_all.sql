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
    "NODENAME" AS nodename,
    "NODENAME_CORRIGE" AS nodename_corrige,
    "STATUT PBO" AS statut_pbo,
    "DATE DE RECETTE" AS date_recette

FROM pbo_non_recette
