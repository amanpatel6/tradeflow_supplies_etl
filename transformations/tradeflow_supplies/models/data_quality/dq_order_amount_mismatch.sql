select o.order_id, o.total_amount, sum(oi.subtotal) as items_total
from main.stg_orders o
left join main.stg_order_items oi on o.order_id = oi.order_id
group by o.order_id, o.total_amount
having round(o.total_amount, 2) != round(sum(oi.subtotal), 2)