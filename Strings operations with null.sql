/*CREATE TABLE understanding_null_values (
    first_name VARCHAR,
    last_name VARCHAR
);
*/


INSERT INTO understanding_null_values (last_name)
VALUES ('Grey'), (null);



Select concat([first_name],[last_name]) as Full_Name
from understanding_null_values;


select concat(null,'Kavita')
from understanding_null_values;


SELECT * FROM sys.tables;


Select * from understanding_null_values
where last_name NOT IN ('Grey');



SELECT *
FROM understanding_null_values
WHERE first_name NOT IN ('Bob');