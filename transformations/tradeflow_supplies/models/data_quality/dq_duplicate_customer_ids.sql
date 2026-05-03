select customer_id, count(*) as occurrences
from main.stg_customers
group by customer_id
having count(*) > 1