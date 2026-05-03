select
cast(id as bigint) as order_item_id,
cast(order_id as bigint) as order_id,
cast(quantity as bigint) as quantity,
cast(unit_price as decimal(10,2)) as unit_price,
cast(subtotal as decimal(10,2)) as subtotal,
cast(created_at as timestamp) as created_at,
cast(updated_at as timestamp) as updated_at,
cast(product__id as bigint) as product_id,
trim(cast(product__name as varchar)) as product_name,
cast(product__price as decimal(10,2)) as product_price,
cast(product__stock_quantity as bigint) as product_stock_quantity,
cast(product__category__id as bigint) as category_id,
trim(cast(product__category__name as varchar)) as category_name,
cast(product__supplier__id as bigint) as supplier_id,
trim(cast(product__supplier__name as varchar)) as supplier_name

from {{ source('bronze', 'order_items') }}