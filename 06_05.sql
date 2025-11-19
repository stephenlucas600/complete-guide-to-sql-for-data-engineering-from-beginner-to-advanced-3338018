select customer_id, order_id, order_timestamp,
lag(order_timestamp, 1) over (partition by customer_id order by order_timestamp) as prev_order
from orders;

select customer_id, order_id, order_timestamp,
lead(order_timestamp, 1) over (partition by customer_id order by order_timestamp) as next_order
from orders;


SELECT 
    customer_id,
    order_id,
    order_timestamp,
    LEAD(order_timestamp) OVER (
        PARTITION BY customer_id 
        ORDER BY order_timestamp ASC
    ) AS next_order
FROM orders;

SELECT 
    customer_id,
    order_id,
    order_timestamp,
    COUNT(*) OVER (PARTITION BY customer_id) AS partition_size
FROM orders
ORDER BY customer_id, order_timestamp;