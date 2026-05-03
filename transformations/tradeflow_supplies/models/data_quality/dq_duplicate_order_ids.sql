select order_id, count(*) as occurrences
from main.stg_orders
group by order_id
having count(*) > 1