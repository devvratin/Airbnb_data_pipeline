-- select * from {{source('dbt_tables', 'hosts')}}

-- select * from {{source('dbt_tables', 'bookings')}}

-- {%- set incremental_flag = 1 %}
-- {%- set incremental_key = '"created_at"' %}

{{ config(materialized='incremental', unique_key='"created_at"') }}

select * from {{ source('dbt_tables', 'hosts')}}
{% if is_incremental() %}
where "created_at" > (select coalesce(max("created_at"), '1900-01-01'::TIMESTAMP_NTZ) from {{this}})
{% endif %}