{% snapshot hubspot_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='id',
        strategy='check',
        check_cols=['archived'],
        hard_deletes='new_record'
    )
}}

select  *  from {{ source ('hubspot', 'owners') }}

{% endsnapshot %}