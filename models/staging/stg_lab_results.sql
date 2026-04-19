with source as (
    select * from {{ source('raw', 'lab_results') }}
),

renamed as (
    select
        result_id,
        patient_id,
        visit_id,
        test_name,
        test_value,
        test_unit,
        tested_at,
        created_at
    from source
)


select * from renamed