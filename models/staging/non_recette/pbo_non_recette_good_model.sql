WITH pbo_non_recette_good AS (

    SELECT * 
    FROM {{ ref("non_recette_all") }}
    WHERE 
        pbo ~ '{{ var("regex_cp") }}'
        OR pbo ~ '{{ var("regex_meb") }}'
        OR pbo ~ '{{ var("regex_pbo") }}'
        OR pbo ~ '{{ var("regex_t") }}'
)

SELECT * FROM pbo_non_recette_good