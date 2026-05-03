select
cast(id as bigint) as supplier_id,
trim(cast(name as varchar)) as supplier_name,
cast(created_at as timestamp) as created_at,
cast(updated_at as timestamp) as updated_at

from {{ source('bronze', 'suppliers') }}