with source as (
    select * from {{ source('raw', 'patients') }}
),

renamed as (
    select
        patient_id,
        nhs_number,
        first_name,
        last_name,
        date_of_birth::date as date_of_birth,
        lower(gender) as gender,
        upper(postcode) as postcode
    from source
)
select * from renamed




