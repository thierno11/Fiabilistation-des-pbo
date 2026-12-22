WITH pbo_gor_not_good AS(

    SELECT * 
    FROM {{ ref('pbo_gor_model') }}
    WHERE 
        NOT(
            pbo ~ '{{ var("regex_cp") }}'
            OR pbo ~ '{{ var("regex_meb") }}'
            OR pbo ~ '{{ var("regex_pbo") }}'
            OR pbo ~ '{{ var("regex_t") }}'
    )
),

pbo_gor_normalize AS(

    SELECT  {{ normalize_pbo('pbo') }} AS pbo,
            date_recette,install_date,plaque
    FROM pbo_gor_not_good 
)


SELECT * FROM pbo_gor_normalize
WHERE 
            pbo ~ '{{ var("regex_cp") }}'
            OR pbo ~ '{{ var("regex_meb") }}'
            OR pbo ~ '{{ var("regex_pbo") }}'
            OR pbo ~ '{{ var("regex_t") }}'

