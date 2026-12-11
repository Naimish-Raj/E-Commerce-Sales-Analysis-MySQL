
USE ecommerce_analysis;

-- 6. Monthly sales analysis

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.status = 'Delivered'
AND p.payment_status = 'Paid'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- 7. Month-over-month revenue growth using CTE and LAG()

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE o.status = 'Delivered'
    AND p.payment_status = 'Paid'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),
sales_with_previous AS (
    SELECT
        sales_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    revenue,
    previous_month_revenue,
    ROUND(
        (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS growth_percentage
FROM sales_with_previous;


-- 8. Highest revenue product in each category

WITH product_revenue AS (
    SELECT
        c.category_name,
        pr.product_name,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM categories c
    JOIN products pr
        ON c.category_id = pr.category_id
    JOIN order_items oi
        ON pr.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE o.status = 'Delivered'
    AND p.payment_status = 'Paid'
    GROUP BY c.category_id, c.category_name,
             pr.product_id, pr.product_name
),
ranked_products AS (
    SELECT
        category_name,
        product_name,
        revenue,
        ROW_NUMBER() OVER (
            PARTITION BY category_name
            ORDER BY revenue DESC
        ) AS product_rank
    FROM product_revenue
)
SELECT
    category_name,
    product_name,
    revenue
FROM ranked_products
WHERE product_rank = 1;


-- 9. Find customers who have never placed an order

SELECT
    cu.customer_id,
    cu.customer_name,
    cu.email
FROM customers cu
LEFT JOIN orders o
    ON cu.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- 10. Calculate average order value

WITH order_totals AS (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_amount
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE o.status = 'Delivered'
    AND p.payment_status = 'Paid'
    GROUP BY o.order_id
)
SELECT
    ROUND(AVG(order_amount), 2) AS average_order_value
FROM order_totals;
