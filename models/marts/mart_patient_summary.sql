with patients as (
    select * from {{ ref('stg_patients') }}
),
visits as (
    select * from {{ ref('stg_visits') }}
),

patient_visits as (
    select
        p.patient_id,
        p.nhs_number,
        p.first_name,
        p.last_name,
        p.date_of_birth::date as date_of_birth,
        p.gender as gender,
        p.postcode as postcode,
        count(v.visit_id) as total_visits,
        min(v.visit_date) as first_visit_date,
        max(v.visit_date) as last_visit_date,
        max(v.discharge_date) as last_discharge_date
    from patients p
    left join visits v on p.patient_id = v.patient_id
    group by p.patient_id, p.nhs_number, p.first_name, p.last_name, p.date_of_birth, p.gender, p.postcode

)
select * from patient_visits