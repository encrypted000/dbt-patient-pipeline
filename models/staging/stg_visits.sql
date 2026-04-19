with source as (
    select * from {{ source('raw', 'visits') }}
),

renamed as (
    select
        visit_id,
        patient_id,
        hospital_code,
        visit_date,
        diagnosis_code,
        consultant,
        discharge_date,
        created_at
    from source
)

select * from renamed