CREATE TABLE employees (id INTEGER PRIMARY KEY, name TEXT, department TEXT, salary INTEGER, manager_id INTEGER);
INSERT INTO employees VALUES
 (1,'Ana','Engineering',150000,NULL),(2,'Ben','Engineering',150000,1),(3,'Chloe','Engineering',120000,1),
 (4,'Dev','Sales',90000,1),(5,'Emma','Sales',110000,4),(6,'Felix','Sales',70000,4),(7,'Gia','Support',65000,4);

CREATE TABLE logins (user_id INTEGER, login_date TEXT);
INSERT INTO logins VALUES
 (1,'2026-03-01'),(1,'2026-03-02'),(1,'2026-03-03'),(1,'2026-03-07'),(1,'2026-03-08'),
 (2,'2026-03-01'),(2,'2026-03-03'),(2,'2026-03-04'),(3,'2026-03-05');

CREATE TABLE orders (order_id INTEGER PRIMARY KEY, customer_id INTEGER, order_date TEXT, amount INTEGER);
INSERT INTO orders VALUES
 (1,10,'2026-01-05',50),(2,11,'2026-01-09',80),(3,10,'2026-02-02',120),(4,12,'2026-02-14',40),
 (5,11,'2026-02-20',60),(6,10,'2026-03-01',30),(7,13,'2026-03-03',200);

CREATE TABLE contacts (id INTEGER, email TEXT);
INSERT INTO contacts VALUES (1,'a@x.com'),(2,'b@x.com'),(3,'a@x.com'),(4,'c@x.com'),(5,'b@x.com'),(6,'a@x.com');

CREATE TABLE sales (rep TEXT, quarter TEXT, revenue INTEGER);
INSERT INTO sales VALUES ('Ana','Q1',100),('Ana','Q2',150),('Ben','Q1',80),('Ben','Q2',60),('Ben','Q3',90);