WITH pbo_not_good AS (

    SELECT *
    FROM {{ ref("recette_normalize") }}

    WHERE NOT (
        pbo ~ '{{ var("regex_cp") }}'
        OR pbo ~ '{{ var("regex_meb") }}'
        OR pbo ~ '{{ var("regex_pbo") }}'
        OR pbo ~ '{{ var("regex_t") }}'
    )
)

SELECT *
FROM pbo_not_good


