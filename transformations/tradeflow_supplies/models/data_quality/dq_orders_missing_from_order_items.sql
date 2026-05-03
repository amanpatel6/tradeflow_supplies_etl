select 
o.order_id

from main.stg_orders o

left join main.stg_order_items oi on o.order_id = oi.order_id

where 
oi.order_id is null