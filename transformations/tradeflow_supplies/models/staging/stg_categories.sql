select
cast(id as bigint) as category_id,
trim(cast(name as varchar)) as category_name,
cast(created_at as timestamp) as created_at,
cast(updated_at as timestamp) as updated_at

from {{ source('bronze', 'categories') }}
