{{ config(
    materialized='incremental',
    unique_key='result_id'
) }}

with lab_results as (

    select * from {{ ref('stg_lab_results') }}

),

patients as (

    select * from {{ ref('stg_patients') }}

),

enriched as (

    select
        lr.result_id,
        lr.patient_id,
        p.nhs_number,
        lr.test_name,
        lr.test_value,
        lr.test_unit,
        lr.tested_at,
        current_timestamp as loaded_at
    from lab_results lr
    left join patients p using (patient_id)

)

select * from enriched

{% if is_incremental() %}

    where tested_at > (select max(tested_at) from {{ this }})

{% endif %}