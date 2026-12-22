
SELECT * 
FROM {{ ref('non_recette_normalize') }}
WHERE NOT(
        pbo ~ '{{ var("regex_cp") }}'
        OR pbo ~ '{{ var("regex_meb") }}'
        OR pbo ~ '{{ var("regex_pbo") }}'
        OR pbo ~ '{{ var("regex_t") }}'
)