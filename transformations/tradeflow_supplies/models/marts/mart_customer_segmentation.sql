select
    c.customer_id,
    c.customer_first_name,
    c.customer_last_name,
    c.customer_email,
    c.customer_city,
    c.customer_country,
    count(distinct o.order_id) as total_orders,
    sum(o.total_amount) as total_revenue,
    avg(o.total_amount) as avg_order_value,
    min(o.order_date) as first_order_date,
    max(o.order_date) as last_order_date,
    case
        when max(o.order_date) >= current_date - interval '90 days' then 'active'
        else 'lapsed'
    end as customer_status

from {{ ref('stg_customers') }} c
left join {{ ref('stg_orders') }} o on c.customer_id = o.customer_id

group by
    c.customer_id,
    c.customer_first_name,
    c.customer_last_name,
    c.customer_email,
    c.customer_city,
    c.customer_country