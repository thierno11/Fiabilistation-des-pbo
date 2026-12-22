
{{ config(materialized='table') }}

WITH const_good AS(
    SELECT *
    FROM {{ ref('stg_const_fibre') }}
    WHERE 
       pbo ~ '{{ var("regex_cp") }}'
    OR pbo ~ '{{ var("regex_meb") }}'
    OR pbo ~ '{{ var("regex_pbo") }}'
    OR pbo ~ '{{ var("regex_t") }}'
)

SELECT * FROM const_good