select oi.order_item_id, oi.product_id
from main.stg_order_items oi
left join main.stg_products p on oi.product_id = p.product_id
where p.product_id is null