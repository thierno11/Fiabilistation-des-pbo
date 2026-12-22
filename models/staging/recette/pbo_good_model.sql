WITH pbo_good AS (

    SELECT plaque_pbo as pbo,
           plaque,
           datederecette as date_recette
    FROM {{ ref("pbo_recette_model") }}

    WHERE
        plaque_pbo ~ '{{ var("regex_cp") }}'
        OR plaque_pbo ~ '{{ var("regex_meb") }}'
        OR plaque_pbo ~ '{{ var("regex_pbo") }}'
        OR plaque_pbo ~ '{{ var("regex_t") }}'

)

SELECT *
FROM pbo_good

