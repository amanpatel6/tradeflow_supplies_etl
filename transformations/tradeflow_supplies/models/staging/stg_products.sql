select
cast(id as bigint) as product_id,
trim(cast(name as varchar)) as product_name,
cast(price as decimal(10,2)) as product_price,
cast(stock_quantity as bigint) as stock_quantity,
cast(created_at as timestamp) as created_at,
cast(updated_at as timestamp) as updated_at,
cast(category__id as bigint) as category_id,
trim(cast(category__name as varchar)) as category_name,
cast(supplier__id as bigint) as supplier_id,
trim(cast(supplier__name as varchar)) as supplier_name

from {{ source('bronze', 'products') }}