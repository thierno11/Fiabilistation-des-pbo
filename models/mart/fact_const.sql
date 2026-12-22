{{ config(materialized="table") }}

select pbo, REGEXP_REPLACE(plaque,'^([A-Z0-9]+)_([A-Z0-9]+).*','\1_\2') as plaque
from {{ ref('stg_const_fibre') }}