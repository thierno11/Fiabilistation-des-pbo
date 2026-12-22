WITH pbo_non_recette_not_good AS (

    SELECT * 
    FROM {{ ref("non_recette_all") }}
    WHERE NOT(
        pbo ~ '{{ var("regex_cp") }}'
        OR pbo ~ '{{ var("regex_meb") }}'
        OR pbo ~ '{{ var("regex_pbo") }}'
        OR pbo ~ '{{ var("regex_t") }}'
    )
),

non_recette_normalize AS (
    SELECT 
        id,id_node,location,nodename,
        {{ normalize_pbo("pbo") }} as pbo,
        statut_pbo,
        date_recette

    FROM pbo_non_recette_not_good
)


SELECT * 
FROM non_recette_normalize 