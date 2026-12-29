-- 1. Find the second highest salary.

select max(salary) 
from employees
where salary < (
	select max(salary)
	from employees
	);

SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
OFFSET 1 ROW FETCH NEXT 1 ROW ONLY;


with ranked_salary as(
select 
	name,
	salary,
	dense_rank() over(order by salary desc) as sorted_salary
from employees
)
select salary 
from ranked_salary
where sorted_salary = 2;


ALTER TABLE employees ALTER COLUMN name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN department VARCHAR(100);
-- 2. Find the second highest salary in each department.
with salary_per_department as (
select 
	department,
	salary,
	dense_rank() over(partition by department order by salary) as rk
from employees
)
select * from salary_per_department
where  rk = 2;

ALTER TABLE [contacts] ALTER COLUMN email VARCHAR(100);

--3. Find duplicate rows in a table.
select email, count(*)
from [dbo].[contacts]
group by email
having count(*) >= 2;


-- 4. Delete duplicate rows but keep one copy.
with duplicate_rows as(
select 
email,
id,
dense_rank() over(partition by email order by id asc) as rnk
from contacts
)
--delete
select * from duplicate_rows
where rnk >=2;

ALTER TABLE employees ALTER COLUMN department VARCHAR(100);
--5. Find employees earning more than their department's average.
with aveg_sal_by_department as(
select distinct
department,
avg(salary) over(partition by department) as avg_sal
from employees
)
select * from
aveg_sal_by_department  
join employees
on employees.department = aveg_sal_by_department.department
and employees.salary > aveg_sal_by_department.avg_sal;


--6. List each employee with their manager's name.
select e.id, e.name, m.manager_id, m.name as manager_name
from employees as e
left join
employees as m
on m.id = e.manager_id;

--7 
select e.id, e.name,e.salary as employee_salary, m.manager_id, m.name as manager_name, m.salary
from employees as e
left join
employees as m
on m.id = e.manager_id
and m.salary< e.salary;


--8. Find each user's login streaks (consecutive days).
ALTER TABLE logins ALTER COLUMN login_date VARCHAR(100);
select * from logins;

with login_diff as(
select 
user_id, 
login_date,
lag(login_date)over (partition by user_id order by login_date) as next_date
from logins)
select *, 
datediff(day, next_date,login_date)
from login_diff
where next_date is not null;


WITH sorted_cohort AS (
select 
	user_id,
	login_date,
	row_number() over (partition by user_id order by login_date) as sorted_login_date
	from logins
),
streak_base_date_tracker as(
select 
	user_id,
	login_date,
	sorted_login_date,
	dateadd(day, -sorted_login_date, login_date) as streak_base_date
	from sorted_cohort
	)
	select user_id, streak_base_date, count(login_date)
	from streak_base_date_tracker
	group by user_id, streak_base_date
	order by user_id, streak_base_date;



--9. . Find each user's longest streak.
WITH sorted_cohort AS (
  SELECT
    user_id,
    login_date,
    ROW_NUMBER() OVER (
      PARTITION BY user_id ORDER BY login_date ) AS sorted_login_date
  FROM logins
),
streak_base_date_tracker AS (
  SELECT
    user_id,
    login_date,
    DATEADD(day, -sorted_login_date, login_date) AS streak_base_date
  FROM sorted_cohort
),
streak_lengths AS (
  SELECT
    user_id,
    COUNT(login_date) AS streak_days
  FROM streak_base_date_tracker
  GROUP BY user_id, streak_base_date
)
SELECT
  user_id,
  MAX(streak_days) AS longest_streak
FROM streak_lengths
GROUP BY user_id
ORDER BY user_id;


--10.

ALTER TABLE sales ALTER COLUMN rep VARCHAR(100);
ALTER TABLE sales ALTER COLUMN quarter VARCHAR(100);
-- 11. 11. Turn rows into columns (pivot quarterly revenue
SELECT rep,
       SUM(CASE WHEN quarter = 'Q1' THEN revenue ELSE 0 END) AS q1,
       SUM(CASE WHEN quarter = 'Q2' THEN revenue ELSE 0 END) AS q2,
       SUM(CASE WHEN quarter = 'Q3' THEN revenue ELSE 0 END) AS q3
FROM sales
GROUP BY rep;