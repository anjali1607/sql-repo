IF OBJECT_ID('dbo.orders', 'U') IS NOT NULL
    DROP TABLE dbo.orders;

CREATE TABLE dbo.orders (
    order_id      INT            NOT NULL PRIMARY KEY,
    customer_name NVARCHAR(100)  NOT NULL,
    order_date    DATE           NOT NULL,
    delivery_date DATE           NULL,
    order_total   DECIMAL(10, 2) NOT NULL
);

INSERT INTO dbo.orders (order_id, customer_name, order_date, delivery_date, order_total)
VALUES
    (1,  N'Aarav Mehta',     '2025-01-15', '2025-01-18',  1200.00),
    (2,  N'Priya Nair',      '2025-02-25', '2025-03-02',  3450.50),
    (3,  N'Rohan Kulkarni',  '2025-03-29', '2025-04-03',   890.00),
    (4,  N'Sneha Joshi',     '2025-04-05', '2025-04-05',   540.00),
    (5,  N'Vikram Deshmukh', '2025-05-19', '2025-05-24',  4200.00),
    (6,  N'Ananya Iyer',     '2025-06-30', '2025-07-04',  1980.25),
    (7,  N'Kabir Verma',     '2025-07-14', '2025-07-17',  2750.00),
    (8,  N'Meera Rao',       '2025-08-22', '2025-08-29',  6100.00),
    (9,  N'Aditya Patil',    '2025-09-10', '2025-09-12',   760.00),
    (10, N'Diya Chatterjee', '2025-10-01', '2025-10-06',  3120.75),
    (11, N'Siddharth Menon', '2025-11-18', '2025-11-25',  5300.00),
    (12, N'Kavya Pillai',    '2025-12-28', '2026-01-03',  4890.00),
    (13, N'Arjun Kapoor',    '2026-01-08', '2026-01-11',  1420.00),
    (14, N'Neha Bansal',     '2026-01-24', '2026-01-28',  2290.00),
    (15, N'Rishabh Tiwari',  '2026-02-26', '2026-03-01',  3675.00),
    (16, N'Pooja Sengupta',  '2026-03-31', '2026-04-04',  8400.00),
    (17, N'Manish Agarwal',  '2026-04-12', '2026-04-16',  1650.00),
    (18, N'Tara Malhotra',   '2026-07-20', '2026-07-23',  2910.00),
    (19, N'Devansh Hegde',   '2026-10-15', NULL,          4150.00),
    (20, N'Ishita Sen',      '2026-12-20', NULL,          5600.00);