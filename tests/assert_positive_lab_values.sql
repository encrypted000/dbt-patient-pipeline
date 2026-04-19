-- This test fails if any lab result has a negative test value
-- A negative eGFR or creatinine reading is impossible and indicates bad data

select
    result_id,
    test_name,
    test_value
from {{ ref('stg_lab_results') }}
where test_value < 0