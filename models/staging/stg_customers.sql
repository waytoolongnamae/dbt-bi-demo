{{ config(materialized='view') }}

with customer_data as (
    select 
        1 as customer_id,
        'Customer One' as customer_name,
        'customer1@example.com' as email,
        'New York' as city,
        'USA' as country
    union all
    select 
        2 as customer_id,
        'Customer Two' as customer_name,
        'customer2@example.com' as email,
        'London' as city,
        'UK' as country
    union all
    select 
        3 as customer_id,
        'Customer Three' as customer_name,
        'customer3@example.com' as email,
        'Sydney' as city,
        'Australia' as country
    union all
    select 
        4 as customer_id,
        'Customer Four' as customer_name,
        'customer4@example.com' as email,
        'Toronto' as city,
        'Canada' as country
    union all
    select 
        5 as customer_id,
        'Customer Five' as customer_name,
        'customer5@example.com' as email,
        'Berlin' as city,
        'Germany' as country
)

select *
from customer_data