select
    order_id,
    customer_id,
    order_date,
    amount,
    order_status,
    case when order_status = 'completed' then amount else 0 end as completed_amount
from {{ ref('stg_orders') }}
