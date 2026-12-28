Select * from orders;

-- EXPLORE DATETRUNC FUNCTION
-- 1. Monthly Revenue Grouping (month): 
-- Aggregate total sales (SUM(order_total)) grouped by the first day of each order month.
select 
datetrunc(month, order_date) as order_month,  -- return a date
sum(order_total) as total_sales
from orders
group by datetrunc(month, order_date)
order by order_month-- order_month;


-- 2. Weekly Sales Trend (week): 
-- Group orders by the start of the week to analyze weekly purchasing patterns.
select 
datetrunc(week, order_date) as by_week,
sum(order_total) weekly_sales
from orders
group by datetrunc(week, order_date)
order by by_week;


--3. Quarterly Performance (quarter): 
-- Summarize order counts by the start of each fiscal quarter.
select
datetrunc(quarter, order_date) as fiscal_quarter,
count(order_id) as order_count
from orders
group by datetrunc(quarter, order_date)


-- 4. Annual Volume (year): 
-- Group total revenue by the calendar year start date.
select 
datetrunc(year ,order_date) as start_date,
sum(order_total) as total_revenue
from orders
group by datetrunc(year ,order_date)



-- 5. Monthly Active Customers (month): 
-- Count distinct customers per truncated month.
select
count(distinct customer_name) as distinct_customer,
datetrunc(month, order_date) as customer_per_month
from orders
group by datetrunc(month, order_date)
order by customer_per_month


-- 6. Weekly Cohort Analysis (week): 
-- Truncate delivery_date to the week-start to track weekly fulfillment batches.
select 
count(order_id) as batch_count,
datetrunc(ISOWK, delivery_date) as weekly_batch -- Week starting Monday
from orders
where delivery_date is not null
group by datetrunc(ISOWK, delivery_date)  -- Week starting Monday
order by weekly_batch;


-- 7. Quarterly Run-rate (quarter): 
-- Calculate total revenue for the current quarter using DATETRUNC on the current date.

/* select 
datetrunc(QUARTER, getdate()) as current_quarter,
sum(order_total) as total_sales
from orders;
*/

select
    datetrunc(quarter, getdate()) as current_quarter,
    sum(order_total) as total_sales
from dbo.orders
where order_date >= datetrunc(quarter, getdate())
  and order_date < dateadd(quarter, 1, datetrunc(quarter, getdate())); -- get the first date of quarte not in dataset


-- 8. Mid-Month Cutoff (month): 
-- Truncate order_date to month-start and add a condition to isolate early-month vs. late-month sales.
-- 8. Mid-Month Cutoff (month):
-- Truncate order_date to month-start and add a condition to isolate early-month vs. late-month sales.
select
    datetrunc(month, order_date) as month_start,
    case
        when day(order_date) <= 15 then 'Early Month'
        else 'Late Month'
    end as half_month_bucket,
    sum(order_total) as total_sales
from dbo.orders
group by
    datetrunc(month, order_date),
    case
        when day(order_date) <= 15 then 'Early Month'
        else 'Late Month'
    end
order by
    month_start,
    half_month_bucket;



-- 9. Yearly Comparison (year): 
-- Join two yearly aggregations together using the year-truncated date as the key.
-- 9. Yearly Comparison (year):
-- Join two yearly aggregations together using the year-truncated date as the key.
with order_yearly as (
    select
        datetrunc(year, order_date) as year_start,
        count(order_id) as order_count,
        sum(order_total) as order_revenue
    from dbo.orders
    group by datetrunc(year, order_date)
),
delivery_yearly as (
    select
        datetrunc(year, delivery_date) as year_start,
        count(order_id) as delivered_count,
        sum(order_total) as delivered_revenue
    from dbo.orders
    where delivery_date is not null
    group by datetrunc(year, delivery_date)
)
select
    coalesce(o.year_start, d.year_start) as year_start,
    coalesce(o.order_count, 0) as order_count,
    coalesce(o.order_revenue, 0) as order_revenue,
    coalesce(d.delivered_count, 0) as delivered_count,
    coalesce(d.delivered_revenue, 0) as delivered_revenue
from order_yearly as o
full outer join delivery_yearly as d
    on o.year_start = d.year_start  -- joining here on aliases works because CTE already exits with column_name alised brfore joinin therefore joining on alaises rather than datetrunc expression as oppose to group by where expression are preferred.
order by year_start;


-- 10. Weekly Bottleneck Identification (week):
-- Compare weekly order intake volume against weekly delivery volume.
with weekly_order_intake as (
    select
        datetrunc(week, order_date) as weekly_ordered,
        count(distinct order_id) as orders_count
    from dbo.orders
    group by datetrunc(week, order_date)
),
weekly_ordered_delivered as (
    select
        datetrunc(week, delivery_date) as weekly_delivery,
        count(distinct order_id) as delivered_count
    from dbo.orders
    where delivery_date is not null
    group by datetrunc(week, delivery_date)
)
select
    coalesce(i.weekly_ordered, d.weekly_delivery) as week_start,
    coalesce(i.orders_count, 0) as orders_count,
    coalesce(d.delivered_count, 0) as delivered_count,
    coalesce(i.orders_count, 0) - coalesce(d.delivered_count, 0) as net_backlog
from weekly_order_intake as i
full outer join weekly_ordered_delivered as d
    on i.weekly_ordered = d.weekly_delivery
order by week_start;