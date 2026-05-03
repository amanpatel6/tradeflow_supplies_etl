select
    oi.product_id,
    oi.product_name,
    oi.category_id,
    oi.category_name,
    oi.supplier_id,
    oi.supplier_name,
    count(distinct oi.order_id) as total_orders,
    sum(oi.quantity) as total_units_sold,
    sum(oi.subtotal) as total_revenue,
    avg(oi.unit_price) as avg_unit_price,
    p.product_price as current_price,
    p.stock_quantity as current_stock

from {{ ref('stg_order_items') }} oi

left join {{ ref('stg_products') }} p on oi.product_id = p.product_id

group by
    oi.product_id,
    oi.product_name,
    oi.category_id,
    oi.category_name,
    oi.supplier_id,
    oi.supplier_name,
    p.product_price,
    p.stock_quantity