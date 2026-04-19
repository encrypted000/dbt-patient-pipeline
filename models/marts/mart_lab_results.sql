with lab_results as(
    select * from {{ ref('stg_lab_results') }}
),

visits as (
    select * from {{ ref('stg_visits') }}
),

patients as (
    select * from {{ ref('stg_patients') }}
),

enriched as (
    select
        lr.result_id,
        p.nhs_number,
        p.first_name,
        p.last_name,
        p.date_of_birth::date as date_of_birth,
        v.hospital_code,
        v.visit_date,
        v.diagnosis_code,
        lr.test_name,
        lr.test_value,
        lr.test_unit,
        lr.tested_at
    from lab_results lr
    left join visits v on lr.visit_id = v.visit_id
    left join patients p on lr.patient_id = p.patient_id

)

select * from enriched