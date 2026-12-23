USE CustomerChurnProject;

-- Identify High-Value Customers who haven't ordered in 60+ days
WITH CustomerMetrics AS (
    SELECT 
        customer_id,
        customer_segment,
        COUNT(order_id) AS total_orders,
        SUM(order_value) AS lifetime_spend,
        MAX(order_date) AS last_order_date,
        DATEDIFF(DAY, MAX(order_date), GETDATE()) AS days_since_last_order
    FROM orders
    WHERE order_status = 'Completed'
    GROUP BY customer_id, customer_segment
)
SELECT 
    customer_segment,
    COUNT(customer_id) AS at_risk_customers,
    CAST(SUM(lifetime_spend) AS DECIMAL(12, 2)) AS revenue_at_risk,
    AVG(days_since_last_order) AS avg_inactive_days
FROM CustomerMetrics
WHERE lifetime_spend >= 10000 
  AND days_since_last_order >= 60
GROUP BY customer_segment
ORDER BY revenue_at_risk DESC;