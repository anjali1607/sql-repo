CREATE TABLE dbo.customer (
    order_id       INT           NOT NULL PRIMARY KEY,
    first_name     VARCHAR(100)  NULL,
    last_name      VARCHAR(100)  NULL,
    order_date     DATE          NOT NULL,
    delivery_date  DATE          NULL,
    order_total    DECIMAL(10,2) NOT NULL
);

INSERT INTO dbo.customer (
    order_id,
    first_name,
    last_name,
    order_date,
    delivery_date,
    order_total
)
VALUES
    (21, '  Sneha  ',          '  Joshi  ',           CAST('2026-12-20' AS DATE), CAST('2026-12-24' AS DATE), 1450.00),
    (22, 'rohan.mehta',        'example.com',         CAST('2026-12-21' AS DATE), CAST('2026-12-23' AS DATE),  820.50),
    (23, 'PRIYA',              'NAIR',                CAST('2026-12-21' AS DATE), CAST('2026-12-26' AS DATE), 2340.00),
    (24, '  Ananya',           'Deshmukh  ',          CAST('2026-12-22' AS DATE), CAST('2026-12-25' AS DATE),  599.00),
    (25, 'Vikram-Singh',       'Kulkarni   ',         CAST('2026-12-22' AS DATE), NULL,                        1990.75),
    (26, '  arjun',            'patil',               CAST('2026-12-23' AS DATE), CAST('2026-12-27' AS DATE), 1120.00),
    (27, 'Meera   (VIP)',      'Iyer',                CAST('2026-12-23' AS DATE), CAST('2026-12-24' AS DATE), 4500.00),
    (28, '   ',                '  ',                  CAST('2026-12-24' AS DATE), NULL,                         350.00),
    (29, 'Kabir  ',            'Choudhary-Rao  ',     CAST('2026-12-24' AS DATE), CAST('2026-12-28' AS DATE), 1785.25),
    (30, 'Neha   ',            'Gokhale',             CAST('2026-12-25' AS DATE), CAST('2026-12-27' AS DATE),  940.00);

