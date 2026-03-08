select
    customer_id,
    customer_name,
    signup_date,
    order_count,
    completed_revenue,
    first_order_date,
    last_order_date
from {{ ref('int_customer_orders') }}
