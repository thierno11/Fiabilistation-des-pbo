{{ config(materialized='table') }}

WITH const_fibre AS (
    SELECT plaque,pbo 
    FROM {{ ref("const_fibre") }}
),
stat_ftth AS (
    SELECT plaque,pbo 
    FROM {{ ref("z_stat_ftth") }}
), 

all_ftth AS (
    SELECT * FROM const_fibre
    UNION
    SELECT * FROM stat_ftth
)

SELECT * FROM all_ftth