-- 1. Create database if it does not already exist
IF DB_ID('CustomerChurnProject') IS NULL
BEGIN
    CREATE DATABASE CustomerChurnProject;
END;
GO

USE CustomerChurnProject;
GO

-- 2. Drop the table if it already exists (prevents "object already exists" error)
DROP TABLE IF EXISTS orders;
GO

-- 3. Create the orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    customer_segment VARCHAR(50) NOT NULL,
    order_date DATE NOT NULL,
    order_value DECIMAL(12, 2) NOT NULL,
    order_status VARCHAR(50) NOT NULL
);
GO

-- 4. Insert the 15 sample order records
INSERT INTO orders (order_id, customer_id, customer_segment, order_date, order_value, order_status)
VALUES
    (101, 1,  'Enterprise', '2026-09-20', 125000.00, 'Completed'),
    (102, 1,  'Enterprise', '2026-10-07', 140000.00, 'Completed'),
    (103, 2,  'Enterprise', '2026-09-05', 210000.00, 'Completed'),
    (104, 2,  'Enterprise', '2026-10-03', 180000.00, 'Completed'),
    (105, 3,  'Enterprise', '2026-10-17', 320000.00, 'Completed'),
    (106, 4,  'Enterprise', '2026-12-12', 290000.00, 'Completed'),
    (107, 5,  'Mid-Market', '2026-10-13',  45000.00, 'Completed'),
    (108, 5,  'Mid-Market', '2026-10-20',  55000.00, 'Completed'),
    (109, 6,  'Mid-Market', '2026-09-27',  85000.00, 'Completed'),
    (110, 7,  'Mid-Market', '2026-10-15',  62000.00, 'Completed'),
    (111, 8,  'SMB',        '2026-10-10',  12000.00, 'Completed'),
    (112, 9,  'SMB',        '2026-10-05',  18000.00, 'Completed'),
    (113, 10, 'SMB',        '2026-10-23',   9500.00, 'Completed'),
    (114, 11, 'SMB',        '2026-09-25',  22000.00, 'Completed'),
    (115, 12, 'SMB',        '2026-10-21',  15000.00, 'Completed');
GO

-- 5. Display the full table cleanly
SELECT *
FROM orders
ORDER BY order_id;