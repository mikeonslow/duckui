-- Sample data initialization script for DuckDB
-- This creates sample tables with demo data

-- Create a sample customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    name VARCHAR,
    email VARCHAR,
    signup_date DATE,
    country VARCHAR
);

-- Insert sample customer data
INSERT INTO customers VALUES
    (1, 'Alice Johnson', 'alice@example.com', '2024-01-15', 'USA'),
    (2, 'Bob Smith', 'bob@example.com', '2024-02-20', 'UK'),
    (3, 'Charlie Brown', 'charlie@example.com', '2024-03-10', 'Canada'),
    (4, 'Diana Prince', 'diana@example.com', '2024-04-05', 'USA'),
    (5, 'Eve Anderson', 'eve@example.com', '2024-05-12', 'Australia');

-- Create a sample orders table
CREATE TABLE IF NOT EXISTS orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR
);

-- Insert sample order data
INSERT INTO orders VALUES
    (101, 1, '2024-06-01', 150.50, 'completed'),
    (102, 2, '2024-06-03', 275.00, 'completed'),
    (103, 1, '2024-06-05', 99.99, 'completed'),
    (104, 3, '2024-06-07', 450.00, 'pending'),
    (105, 4, '2024-06-10', 320.75, 'completed'),
    (106, 5, '2024-06-12', 180.00, 'shipped'),
    (107, 2, '2024-06-15', 510.25, 'completed');

-- Create a view for customer order summary
CREATE VIEW IF NOT EXISTS customer_summary AS
SELECT
    c.customer_id,
    c.name,
    c.country,
    COUNT(o.order_id) as total_orders,
    SUM(o.amount) as total_spent,
    AVG(o.amount) as avg_order_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.country;

-- Show summary
SELECT 'Sample data loaded successfully!' as message;
SELECT COUNT(*) as customer_count FROM customers;
SELECT COUNT(*) as order_count FROM orders;
