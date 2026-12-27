-- 1. Delivery turnaround (days) for completed deliveries
SELECT
    customer_name,
    order_id,
    order_date,
    delivery_date,
    datediff(month, order_date, delivery_date) AS delivery_month,
    datediff(day, order_date, delivery_date) AS delivery_days,
    datediff(quarter, order_date, delivery_date) AS quarter,
    datediff(week, order_date, delivery_date) AS month_
FROM #orders
WHERE delivery_date IS NOT NULL AND datediff(day, order_date, delivery_date) >=3
ORDER BY order_id;

-- 2. Monthly revenue & average delivery time (SQL Server 2022+ can use DATETRUNC)
-- Run in SSMS (SQL Server 2022+)
/*
SELECT
    order_id,
    order_date,
    DATETRUNC(YEAR,    order_date) AS trunc_year,
    DATETRUNC(QUARTER, order_date) AS trunc_quarter,
    DATETRUNC(MONTH,   order_date) AS trunc_month,
    DATETRUNC(WEEK,    order_date) AS trunc_week
FROM #orders
ORDER BY order_id;
*/

SELECT
    DATETRUNC(MONTH, order_date)                                 AS order_month,
    COUNT(*)                                                     AS total_orders,
    SUM(order_total)                                             AS revenue,
    AVG(CAST(DATEDIFF(DAY, order_date, delivery_date) AS FLOAT)) AS avg_delivery_days
FROM #orders
WHERE order_date >= DATEADD(MONTH, -12, CAST('2026-12-27' AS DATE))
GROUP BY DATETRUNC(MONTH, order_date)
ORDER BY order_month;



-- 3. Orders grouped by April fiscal year
SELECT
    CASE
        WHEN MONTH(order_date) >= 4 THEN YEAR(order_date)
        ELSE YEAR(order_date) - 1
    END              AS fiscal_year_start,
    COUNT(*)         AS order_count,
    SUM(order_total) AS total_revenue
FROM #orders
GROUP BY
    CASE
        WHEN MONTH(order_date) >= 4 THEN YEAR(order_date)
        ELSE YEAR(order_date) - 1
    END
ORDER BY fiscal_year_start;


SELECT
    order_id,
    order_date,
    DATEPART(weekday, order_date) AS order_weekday_num,
    DATENAME(weekday, order_date) AS order_weekday_name,

    DATEPART(month, order_date)   AS order_month_num,
    DATENAME(month, order_date)   AS order_month_name
FROM #orders
WHERE delivery_date IS NOT NULL
ORDER BY order_id;