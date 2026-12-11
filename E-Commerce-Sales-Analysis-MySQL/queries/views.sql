
USE ecommerce_analysis;

-- Create sales_details view

CREATE OR REPLACE VIEW sales_details AS
SELECT
    o.order_id,
    cu.customer_name,
    pr.product_name,
    c.category_name,
    o.order_date,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS total_amount,
    o.status AS order_status,
    p.payment_status
FROM orders o
JOIN customers cu
    ON o.customer_id = cu.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products pr
    ON oi.product_id = pr.product_id
JOIN categories c
    ON pr.category_id = c.category_id
JOIN payments p
    ON o.order_id = p.order_id;


-- Test the view

SELECT * FROM sales_details;
