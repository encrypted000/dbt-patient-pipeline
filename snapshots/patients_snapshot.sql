{% snapshot patients_snapshot %}

{{
    config(
      target_schema='snapshots',
      unique_key='patient_id',
      strategy='check',
      check_cols=['registered_gp', 'postcode']
    )
}}

select * from {{ source('raw', 'patients') }}

{% endsnapshot %}