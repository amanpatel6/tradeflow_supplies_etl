select
cast(id as bigint) as order_id,
cast(order_date as date) as order_date,
trim(cast(status as varchar)) as status,
cast(total_amount as decimal(10,2)) as total_amount,
trim(cast(payment_method as varchar)) as payment_method,
cast(created_at as timestamp) as created_at,
cast(updated_at as timestamp) as updated_at,
cast(customer__id as bigint) as customer_id,
trim(cast(customer__email as varchar)) as customer_email,
trim(cast(customer__first_name as varchar)) as customer_first_name,
trim(cast(customer__last_name as varchar)) as customer_last_name,
trim(cast(customer__city as varchar)) as customer_city,
trim(cast(customer__country as varchar)) as customer_country

from {{ source('bronze', 'orders') }}