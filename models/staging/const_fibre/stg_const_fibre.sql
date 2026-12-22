{{ config(materialized='table') }}

WITH const_ftth AS (

    SELECT *
    FROM {{ ref('all_const_fibre') }}

),

const_ftth_normalize AS (

    SELECT
        plaque,
        {{ normalize_pbo('pbo') }} AS pbo
    FROM const_ftth

),
normalize_pbo AS (
    SELECT
        plaque,
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(
                                REGEXP_REPLACE(
                                    REGEXP_REPLACE(
                                        REGEXP_REPLACE(
                                            REGEXP_REPLACE(
                                                pbo,
                                                '^([A-Z0-9]+_[A-Z0-9]+)_M0EB0*([1-9][0-9]*)-A0*([1-9][0-9]*)_.*$',
                                                '\1_MEB\2-A\3'
                                            ),
                                            '^([A-Z0-9]+_[A-Z0-9]+)-POB0*([1-9][0-9]*)_.*$',
                                            '\1_PBO\2'
                                        ),
                                        '^([A-Z0-9]+_[A-Z0-9]+)_PB0*([1-9][0-9]*)_.*$',
                                        '\1_PBO\2'
                                    ),
                                    '^([A-Z0-9]+_[A-Z0-9]+)_Q-BPO0*([1-9][0-9]*)_.*$',
                                    '\1_PBO\2'
                                ),
                                '^([A-Z0-9]+_[A-Z0-9]+)_Q-PB0*([1-9][0-9]*)_.*$',
                                '\1_PBO\2'
                            ),
                            '^([A-Z0-9]+_[A-Z0-9]+)P-BO0*([1-9][0-9]*)_.*$',
                            '\1_PBO\2'
                        ),
                        '^([A-Z0-9]+_[A-Z0-9]+)-P-?B?O?0*([1-9][0-9]*)_.*$',
                        '\1_PBO\2'
                    ),
                    '^([A-Z0-9]+_[A-Z0-9]+)_Q-(T[1-9][A-Z0-9]*)_.*$',
                    '\1_\2'
                ),
                '^([A-Z0-9]+_[A-Z0-9]+)_Q-P?-?B?O?0*([1-9][0-9]*)_.*$',
                '\1_PBO\2'
            ),
            '^([A-Z0-9]+_[A-Z0-9]+)-P-?(B?O|OB)0*([0-9]+)_.*$',
            '\1_PBO\3'
        ) AS pbo
    FROM const_ftth_normalize
)
SELECT *
FROM normalize_pbo


