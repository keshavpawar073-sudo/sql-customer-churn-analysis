-- 1. Create a fresh database for your portfolio project
CREATE DATABASE CustomerChurnProject;
GO

USE CustomerChurnProject;
GO

-- 2. Create the Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    customer_segment VARCHAR(20),
    order_date DATE,
    order_value DECIMAL(10, 2),
    order_status VARCHAR(20)
);
GO

-- 3. Insert realistic sample data (Mix of active and inactive accounts)
INSERT INTO orders (order_id, customer_id, customer_segment, order_date, order_value, order_status) VALUES
-- At-Risk Enterprise Accounts (High spend, >60 days inactive)
(101, 1, 'Enterprise', DATEADD(DAY, -95, GETDATE()), 125000.00, 'Completed'),
(102, 1, 'Enterprise', DATEADD(DAY, -78, GETDATE()), 140000.00, 'Completed'),
(103, 2, 'Enterprise', DATEADD(DAY, -110, GETDATE()), 210000.00, 'Completed'),
(104, 2, 'Enterprise', DATEADD(DAY, -82, GETDATE()), 180000.00, 'Completed'),
(105, 3, 'Enterprise', DATEADD(DAY, -68, GETDATE()), 320000.00, 'Completed'),

-- Healthy Active Enterprise Account (Should NOT show up in at-risk query)
(106, 4, 'Enterprise', DATEADD(DAY, -12, GETDATE()), 290000.00, 'Completed'),

-- At-Risk Mid-Market Accounts
(107, 5, 'Mid-Market', DATEADD(DAY, -72, GETDATE()), 45000.00, 'Completed'),
(108, 5, 'Mid-Market', DATEADD(DAY, -65, GETDATE()), 55000.00, 'Completed'),
(109, 6, 'Mid-Market', DATEADD(DAY, -88, GETDATE()), 85000.00, 'Completed'),
(110, 7, 'Mid-Market', DATEADD(DAY, -70, GETDATE()), 62000.00, 'Completed'),

-- At-Risk SMB Accounts
(111, 8, 'SMB', DATEADD(DAY, -75, GETDATE()), 12000.00, 'Completed'),
(112, 9, 'SMB', DATEADD(DAY, -80, GETDATE()), 18000.00, 'Completed'),
(113, 10, 'SMB', DATEADD(DAY, -62, GETDATE()), 9500.00, 'Completed'),
(114, 11, 'SMB', DATEADD(DAY, -90, GETDATE()), 22000.00, 'Completed'),
(115, 12, 'SMB', DATEADD(DAY, -64, GETDATE()), 15000.00, 'Completed');
GO