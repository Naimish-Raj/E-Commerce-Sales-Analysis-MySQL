
USE ecommerce_analysis;

INSERT INTO customers
(customer_name, email, city, registration_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Delhi', '2025-01-10'),
('Priya Singh', 'priya@gmail.com', 'Mumbai', '2025-01-15'),
('Amit Kumar', 'amit@gmail.com', 'Kolkata', '2025-02-01'),
('Sneha Verma', 'sneha@gmail.com', 'Pune', '2025-02-10'),
('Rohan Das', 'rohan@gmail.com', 'Kolkata', '2025-03-01'),
('Anjali Roy', 'anjali@gmail.com', 'Delhi', '2025-03-05');

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home Appliances');

INSERT INTO products
(product_name, category_id, price, stock)
VALUES
('Laptop', 1, 55000, 10),
('Mobile Phone', 1, 25000, 20),
('Headphones', 1, 2000, 30),
('T-Shirt', 2, 800, 50),
('Jeans', 2, 1500, 40),
('SQL Book', 3, 600, 25),
('Mixer Grinder', 4, 3000, 15),
('Smart Watch', 1, 5000, 12);

