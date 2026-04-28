
with lab_results as (
    select * from {{ ref('stg_lab_results') }}
),

patients as (
    select * from {{ ref('stg_patients') }}
),

egftr_results as (
    select
        lr.patient_id,
        p.nhs_number,
        p.first_name,
        p.last_name,
        lr.test_value as egfr_value,
        lr.tested_at,
        {{ categorise_egfr('lr.test_value') }} as ckd_stage
    from lab_results lr
    left join patients p on lr.patient_id = p.patient_id
    where lr.test_name = 'eGFR'
)

select * from egftr_results 
