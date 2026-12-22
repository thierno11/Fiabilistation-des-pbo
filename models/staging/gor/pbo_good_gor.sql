WITH pbo_gor_good AS(

    SELECT * 
    FROM {{ ref('pbo_gor_model') }}
    WHERE 
        pbo ~ '{{ var("regex_cp") }}'
        OR pbo ~ '{{ var("regex_meb") }}'
        OR pbo ~ '{{ var("regex_pbo") }}'
        OR pbo ~ '{{ var("regex_t") }}'
)

SELECT * FROM pbo_gor_good
