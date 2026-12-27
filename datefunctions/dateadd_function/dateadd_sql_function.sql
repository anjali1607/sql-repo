Select * from [dbo].[orders];

-- EXPLORE DATEADD FUNCTION
-- Promised Delivery (day): Calculate an expected_delivery_date exactly 3 days after order_date.

select 
order_id,
customer_name,
delivery_date,
dateadd(day, 3 , delivery_date) as expected_delivery_date
from [dbo].[orders];

--2. Billing Cycle (month): 
-- Determine the next billing date for a subscription starting on order_date by adding 1 month.
select 
order_id, 
customer_name,
delivery_date,
dateadd(month, 1, order_date) as next_billing_date
from orders;

-- 3. Grace Period (week): 
-- Extend the delivery_date by 2 weeks to represent a customer grace period.
select 
order_id,
customer_name, 
order_date,
delivery_date,
dateadd(week, 2, delivery_date) as extended_delivery_date
from orders;

-- 4. Fiscal Planning (quarter): 
-- Project a target review date 2 quarters ahead of each order_date.
select 
order_id,
order_date,
delivery_date,
dateadd(quarter, 2, order_date) as target_review_date
from orders;


-- 5. Annual Renewal (year): 
-- Calculate the exact 1-year anniversary of each order.
select 
order_id,
order_date,
delivery_date,
dateadd(year, 1 , order_date)as year_anniversary1
from orders;


-- 6. Delivery SLA Breach (day): 
-- Flag orders where the actual delivery_date exceeded a 5-day SLA from order_date.
select 
order_id,
order_date,
delivery_date,
dateadd(day, 5 , order_date) as delayed_date
from orders
where delivery_date > dateadd(day, 5 , order_date)


-- 7. Pre-order Window (day): 
-- Find the date exactly 7 days prior to each order_date.
select 
order_id,
customer_name,
order_date,
delivery_date,
dateadd(DAY, -7 , order_date) as seven_days_prior
from orders;


-- 8. Quarterly Close (month): 
-- Add 3 months to order_date to find the corresponding date in the next fiscal quarter.
select 
order_id , 
customer_name,
dateadd(month, 3 , order_date) as next_fiscal_quarter
from orders;


-- 9. Bi-weekly Installment (week): 
-- Calculate the date for a second payment due 2 weeks after the order.
select
order_id,
customer_name,
order_date,
dateadd(week, 2, order_date) as second_payment
from orders;

 -- 10 Historical Comparison (year): Shift order_date back by 1 year to align with prior-year reporting.
 select
 order_id, 
 dateadd(year, -1, order_date) as prior_year_reporting_date
 from orders;
































