WITH pbo_not_good AS (

    SELECT *
    FROM {{ ref("pbo_recette_model") }}

    WHERE NOT (
        plaque_pbo ~ '{{ var("regex_cp") }}'
        OR plaque_pbo ~ '{{ var("regex_meb") }}'
        OR plaque_pbo ~ '{{ var("regex_pbo") }}'
        OR plaque_pbo ~ '{{ var("regex_t") }}'
    )
),

pbo_normalize AS (

    SELECT   
        REGEXP_REPLACE({{ normalize_pbo('plaque_pbo') }},
                    '^([A-Z0-9]+_[A-Z0-9]+_CP)-([1-9][0-9]*)-([1-9][0-9]*[AB]?)$',
                    '\1\2-\3'
        )AS pbo,
        plaque,
        datederecette AS date_recette

    FROM pbo_not_good
    WHERE datederecette IS NOT NULL

)

SELECT * from pbo_normalize
