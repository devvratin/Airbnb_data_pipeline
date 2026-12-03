{{ config(
    materialized='incremental',
    unique_key='"host_id"'
) }}
select 
    "host_id",
    Replace("host_name", ' ', '') as "host_name",
    "host_since",
    "is_superhost",
    CASE 
        WHEN "response_rate" >95 THEN 'high'
        WHEN "response_rate" >= 80 THEN 'medium'
        When "response_rate" < 80 THEN 'low'
        Else 'Poor'
    END as "response_rate_category",
    "created_at"
from {{ ref('bronze_hostings')}}