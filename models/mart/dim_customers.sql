{{ config(materialized='table') }}

select 
    customer_id,
    customer_name,
    email,
    city,
    country,
    case 
        when country in ('USA', 'Canada') then 'North America'
        when country in ('UK', 'Germany') then 'Europe'
        when country = 'Australia' then 'Oceania'
        else 'Other'
    end as region
from {{ ref('stg_customers') }}