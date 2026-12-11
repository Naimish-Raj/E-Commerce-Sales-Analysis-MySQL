
USE ecommerce_analysis;

-- 1. Total revenue from delivered and paid orders

SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.status = 'Delivered'
AND p.payment_status = 'Paid';


-- 2. Top 5 best-selling products

SELECT
    pr.product_name,
    SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products pr
    ON oi.product_id = pr.product_id
JOIN orders o
    ON oi.order_id = o.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.status = 'Delivered'
AND p.payment_status = 'Paid'
GROUP BY pr.product_id, pr.product_name
ORDER BY total_sold DESC
LIMIT 5;


-- 3. Category-wise revenue

SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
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
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;


-- 4. Top 5 customers by spending

SELECT
    cu.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers cu
JOIN orders o
    ON cu.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.status = 'Delivered'
AND p.payment_status = 'Paid'
GROUP BY cu.customer_id, cu.customer_name
ORDER BY total_spending DESC
LIMIT 5;


-- 5. Find repeat customers

SELECT
    cu.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers cu
JOIN orders o
    ON cu.customer_id = o.customer_id
GROUP BY cu.customer_id, cu.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;
