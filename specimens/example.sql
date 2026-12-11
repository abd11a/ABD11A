-- ============================================================================
-- MONTHLY SALES SUMMARY
-- ============================================================================

WITH monthly_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS order_count,
        SUM(o.quantity * o.unit_price) AS total_sales
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.status = 'COMPLETED'
        AND o.order_date >= '2026-12-01'
        AND o.order_date <  '2027-01-01'
        AND o.deleted_at IS NULL
    GROUP BY c.customer_id, c.customer_name
    HAVING SUM(o.quantity * o.unit_price) >= 100.00
)

/* Classify customers by monthly sales value. */
SELECT
    customer_name,
    order_count,
    ROUND(total_sales, 2) AS revenue,
    CASE
        WHEN total_sales >= 1000 THEN 'Gold'
        WHEN total_sales >= 500  THEN 'Silver'
        ELSE 'Standard'
    END AS customer_tier
FROM monthly_sales
ORDER BY total_sales DESC;
