
USE ecommerce_analysis;

-- Index on order date
CREATE INDEX idx_order_date
ON orders(order_date);

-- Index on customer ID
CREATE INDEX idx_customer_id
ON orders(customer_id);

-- Index on product name
CREATE INDEX idx_product_name
ON products(product_name);


-- Verify indexes on orders table
SHOW INDEX FROM orders;

-- Verify index on products table
SHOW INDEX FROM products;
