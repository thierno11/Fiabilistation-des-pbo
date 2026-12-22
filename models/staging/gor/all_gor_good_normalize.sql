WITH gor_good AS (

    SELECT 
        pbo,
        date_recette,
        install_date,
        plaque
    FROM {{ ref('pbo_good_gor') }}
    
),

gor_normalize AS (

    SELECT 
        pbo,
        date_recette,
        install_date,
        plaque
    FROM {{ ref('gor_normalize') }}
    
),

all_gor AS (
    SELECT * FROM gor_good
    UNION
    SELECT * FROM gor_normalize
),

all_gor_without_duplicate_pbo AS (

    SELECT * FROM (
        SELECT * , ROW_NUMBER() OVER (
            PARTITION BY pbo 
            ORDER BY date_recette DESC
        )
         FROM all_gor
    )  
    WHERE row_number = 1
)



SELECT pbo,
        date_recette,
        install_date,
        plaque
 FROM all_gor_without_duplicate_pbo