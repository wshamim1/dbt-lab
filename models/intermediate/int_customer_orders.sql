select
    c.customer_id,
    c.customer_name,
    c.signup_date,
    count(o.order_id) as order_count,
    sum(case when o.order_status = 'completed' then o.amount else 0 end) as completed_revenue,
    min(o.order_date) as first_order_date,
    max(o.order_date) as last_order_date
from {{ ref('stg_customers') }} c
left join {{ ref('stg_orders') }} o
    on c.customer_id = o.customer_id
group by 1, 2, 3
