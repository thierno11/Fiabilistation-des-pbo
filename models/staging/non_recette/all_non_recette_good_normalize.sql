WITH non_recette_good as (

    SELECT id,id_node,location,nodename,pbo,statut_pbo,date_recette
    FROM {{ ref('pbo_non_recette_good_model') }}
),

non_recette_normalize as (

    SELECT id,id_node,location,nodename,pbo,statut_pbo,date_recette
    FROM {{ ref('non_recette_normalize') }}
    WHERE 
        pbo ~ '{{ var("regex_cp") }}'
        OR pbo ~ '{{ var("regex_meb") }}'
        OR pbo ~ '{{ var("regex_pbo") }}'
        OR pbo ~ '{{ var("regex_t") }}'
),

all_non_recette_good AS (

    SELECT * FROM non_recette_good
    UNION
    SELECT * FROM non_recette_normalize
),

all_non_recette_good_without_duplicated_pbo AS(

    SELECT *
    FROM (
        SELECT *,ROW_NUMBER() OVER(
            PARTITION BY pbo
            ORDER BY date_recette DESC
        )
        FROM all_non_recette_good
    )
    WHERE row_number = 1
)

SELECT 
    id,id_node,location,nodename,pbo,statut_pbo,date_recette
FROM all_non_recette_good_without_duplicated_pbo