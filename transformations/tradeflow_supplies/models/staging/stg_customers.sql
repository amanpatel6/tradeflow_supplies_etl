select
cast(id as bigint) as customer_id,
trim(cast(email as varchar)) as customer_email,
trim(cast(first_name as varchar)) as customer_first_name,
trim(cast(last_name as varchar)) as customer_last_name,
trim(cast(city as varchar)) as customer_city,
trim(cast(country as varchar)) as customer_country,
cast(created_at as timestamp) as created_at,
cast(updated_at as timestamp) as updated_at

from {{ source('bronze', 'customers') }}