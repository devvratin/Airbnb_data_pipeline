-- select * from {{source('dbt_tables', 'listings')}}

-- select * from {{source('dbt_tables', 'bookings')}}

{{- config(materialized='incremental', unique_key='"created_at"') }}


select * from {{ source('dbt_tables', 'listings')}}
{% if is_incremental() %}
where "created_at" > (select coalesce(max("created_at"), '1900-01-01'::TIMESTAMP_NTZ) from {{ this}})
{% endif %}