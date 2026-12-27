INSERT INTO understanding_joins_1 (ID)
VALUES
    (1),
    (2),
    (3),
    (4),
    (5),
    (NULL),
    (1);


INSERT INTO understanding_joins_2 (ID)
VALUES
    (1),
    (2),
    (NULL),
    (1);



Select * from understanding_joins_1 as a
inner join 
understanding_joins_2 as b 
on a.ID = b.ID  --null values are not returned-- Inner Join


Select * from understanding_joins_1 as a
left join 
understanding_joins_2 as b 
on a.ID = b.ID  --null values are returned --Left Join


Select * from understanding_joins_1 as a
right join 
understanding_joins_2 as b 
on a.ID = b.ID  --null values are returned--Right Join


Select * from understanding_joins_1 as a
join 
understanding_joins_1 as b 
on a.ID = b.ID  --null values are not returned --Self Join


Select * from understanding_joins_1 as a
full outer join 
understanding_joins_2 as b 
on a.ID = b.ID  --null values are returned from both the table
--1 null is from right table 1 null is from left table


Select * from understanding_joins_1 as a
cross join 
understanding_joins_2 as b 
  --null values are returned from both the table


Select * from understanding_joins_1 as a
NATURAL JOIN
understanding_joins_1 as b 
on a.ID = b.ID  -- 


Select  * from understanding_joins_1
intersect 
Select * from understanding_joins_2; --null are returned too


Select  * from understanding_joins_1
union
Select * from understanding_joins_2; --null are returned too


Select  * from understanding_joins_1
union all
Select * from understanding_joins_2; --null are returned too