Select * from [dbo].[orders];

-- EXPLORE DATEDIFF FUNCTION
--1. Fulfillment Duration (day): 
-- Compute the exact number of days taken to deliver each order.
select 
order_id, 
customer_name, 
datediff(day, order_date, delivery_date) delivery_for_order
from orders
WHERE delivery_date >= order_date;


--2. Monthly Aging (month): Calculate how many full calendar month boundaries were crossed between ordering and delivery.
select 
order_id, 
customer_name, 
datediff(month, order_date, delivery_date) month_boundaries
from orders
WHERE delivery_date >= order_date;


--3. Weekly Lead Time (week): Determine the difference in weeks between order_date and delivery_date.
select
order_id,
order_date,
delivery_date,
datediff(week , order_date,delivery_date) as delivery_difference_inweeks
from orders;

--4. Customer Tenure (year): Find the difference in years between a fixed reference point (e.g., '2026-12-31') and order_date.
SELECT
    order_id,
    customer_name,
    order_date,
    delivery_date,
    DATEDIFF(year, order_date, CAST('2026-12-31' AS date)) AS tenure_years
FROM orders


--5. Quarterly Span (quarter): Calculate how many quarters elapse between order_date and delivery_date.
SELECT
    order_id,
    customer_name,
    order_date,
    delivery_date,
    DATEDIFF(quarter, order_date, delivery_date) AS quarter_span
FROM dbo.orders_practice
WHERE delivery_date IS NOT NULL;

--6. Late Delivery Check (day): Filter for orders where the difference between delivery and order date is greater than 4 days.
select 
order_id, 
order_date, 
delivery_date,
DATEDIFF(day, order_date, delivery_date) as diff
from orders
where DATEDIFF(day, order_date, delivery_date) > 4;

--7. Same-Day Fulfillment (day): Identify orders where the day difference is exactly 0.
select 
order_id, 
order_date, 
delivery_date,
DATEDIFF(day, order_date, delivery_date) as diff
from orders
where DATEDIFF(day, order_date, delivery_date) = 0;

--8. Long-tail Fulfillment (month): Find orders where the delivery month is at least 1 month after the order month.
select 
order_id,
order_date,
delivery_date,
datediff(month, order_date, delivery_date) diff_
from
orders
where (delivery_date > order_date) AND 
datediff(month, order_date, delivery_date) >=1 ;

--9. Year-End Straddle (year): 
-- Compare the year difference versus day difference for orders spanning across New Year's Eve.

SELECT
    order_id,
    customer_name,
    order_date,
    delivery_date,
    DATEDIFF(year, order_date, delivery_date) AS year_diff,
    DATEDIFF(day,  order_date, delivery_date) AS day_diff
FROM dbo.orders_practice
WHERE delivery_date IS NOT NULL
  AND DATEDIFF(year, order_date, delivery_date) > 0; -- year_diff is 1, while day_diff is only 6



--10. Stale Orders (week): 
-- For orders still awaiting delivery (delivery_date IS NULL), 
-- calculate how many weeks have passed since order_date relative to today.
SELECT
    order_id,
    customer_name,
    order_date,
    delivery_date,
    DATEDIFF(week, order_date, CAST('2026-12-27' AS DATE)) AS week_passed_1,  -- GETDATE() WORKS
    DATEDIFF(week, order_date, GETDATE()) AS week_passed_1  -- GETDATE() WORKS
FROM dbo.orders_practice
WHERE delivery_date IS NULL;