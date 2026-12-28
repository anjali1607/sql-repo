-- SELECT * FROM sys.tables;
select * from customer; --


Select concat(first_name,last_name) as Full_Name -- NULLs become '' (NOT NULL); NULL+NULL -> ''
from customer;


select *, concat(null,'Kavita') -- NULL arg becomes '' -> returns 'Kavita' (note: -- breaks alias)
from customer; -- still returns 'Kavita' even when table columns are NULL


-- String literal (value) work in SINGLE QUOTES
SELECT * FROM dbo.customer WHERE first_name = 'PRIYA'; -- NULL rows evaluate UNKNOWN -> excluded

-- Delimited identifier (column/table name)
SELECT "first_name" FROM dbo.customer;   -- NULLs returned as NULL
SELECT [first_name] FROM dbo.customer;   -- NULLs returned as NULL

-- NOT EQUAL OPERATOR
SELECT *
FROM customer
WHERE last_name <> 'Gokhale'; -- excludes NULL rows (NULL <> 'Gokhale' is UNKNOWN)


-- Use IN Operator for more then 2 values. 
SELECT *
FROM customer
WHERE first_name IN ('Kabir','Neha'); -- excludes NULL rows


-- Use NOT IN Operator for more then 2 values. 
SELECT *
FROM customer
WHERE first_name NOT IN ('Bob'); -- excludes NULL rows; if list/subquery has NULL -> 0 rows

-- Trimming, casing, and length
SELECT TRIM(first_name) AS clean_first -- NULL in -> NULL out
FROM dbo.customer;

SELECT LTRIM(first_name) AS ltrimmed_first -- NULL in -> NULL out
FROM dbo.customer;

SELECT RTRIM(last_name) AS rtrimmed_last -- NULL in -> NULL out
FROM dbo.customer;

SELECT UPPER(TRIM(first_name)) AS upper_first -- NULL in -> NULL out
FROM dbo.customer;

SELECT LOWER(TRIM(last_name)) AS lower_last -- NULL in -> NULL out
FROM dbo.customer;

SELECT LEN(first_name) AS len_no_trailing_spaces -- NULL in -> NULL out (ignores trailing spaces)
FROM dbo.customer;

SELECT DATALENGTH(first_name) AS byte_length -- NULL in -> NULL out (counts bytes incl. spaces)
FROM dbo.customer;


-- Slicing and searching
-- returns N characters
SELECT LEFT(TRIM(first_name), 3) AS prefix_3 -- NULL in -> NULL out
FROM dbo.customer;

SELECT RIGHT(TRIM(last_name), 3) AS suffix_3 -- NULL in -> NULL out
FROM dbo.customer;

-- SUBSTRING(column, position, len)
SELECT SUBSTRING(TRIM(first_name), 2, 4) AS mid_slice -- NULL in -> NULL out
FROM dbo.customer;

-- returns the index(integer) of substring - finds starting position
SELECT CHARINDEX('.', first_name) AS dot_pos -- NULL in -> NULL out (0 if absent)
FROM dbo.customer;

-- returns the index(integer) PAT is for pettern
SELECT PATINDEX('%[^a-zA-Z ]%', TRIM(first_name)) AS special_pos -- NULL in -> NULL out (0 if absent)
FROM dbo.customer;

-- Replacing, editing, reversing, repeating
-- replace(col, old_char, new_char)
SELECT first_name, REPLACE(TRIM(first_name), ' ', '_') AS underscored -- NULL in -> NULL out
FROM dbo.customer;

-- Wohoo same property as replace but all at once.
-- the second and third pram must contain equal number of characters. if 3 old char then 3 old char.
SELECT 
first_name, TRANSLATE(TRIM(first_name), '-_', '  ') AS normalized_sep_ln, -- NULL in -> NULL out
last_name, TRANSLATE(TRIM(last_name), '-_.', '   ') AS normalized_sep_ln -- NULL in -> NULL out
FROM dbo.customer;

-- first position - 2 elements and prefix with "XX"
SELECT STUFF(TRIM(first_name), 1, 2, 'XX') AS masked_start -- NULL in -> NULL out
FROM dbo.customer;

SELECT REVERSE(TRIM(last_name)) AS reversed_last -- NULL in -> NULL out
FROM dbo.customer;

-- output 4 stars 
SELECT REPLICATE('*', 4) AS stars -- constant args -> unaffected by NULL rows
FROM dbo.customer;

SELECT SPACE(2) AS two_spaces -- constant arg -> unaffected by NULL rows
FROM dbo.customer;

-- Joining and splitting
-- CONCAT_WS(separator, col1, col2)
SELECT CONCAT_WS(' ', NULLIF(TRIM(first_name), ''), NULLIF(TRIM(last_name), '')) AS full_name -- skips NULLs; NULL if sep is NULL
FROM dbo.customer;

-- return all values in 1 single row
SELECT STRING_AGG(TRIM(first_name), ', ') WITHIN GROUP (ORDER BY order_id) AS customer_list -- skips NULL rows
FROM dbo.customer
WHERE NULLIF(TRIM(first_name), '') IS NOT NULL;

SELECT c.order_id, s.value AS token, s.ordinal -- NULL input -> 0 rows (dropped by CROSS APPLY)
FROM dbo.customer AS c
CROSS APPLY STRING_SPLIT(TRIM(c.first_name), '-', 1) AS s
WHERE c.first_name LIKE '%-%';


-- Formatting, identifiers, JSON, code points, phonetics
-- 820.50 820.500
SELECT order_total, FORMAT(order_total, 'N3') AS formatted_amt -- NULL in -> NULL out
FROM dbo.customer;


SELECT order_total, STR(order_total, 7, 8) AS str_amt -- NULL in -> NULL out (note: 7,8 errors; len must fit decimals)
FROM dbo.customer;

-- return [PRIYA]
SELECT QUOTENAME(TRIM(first_name)) AS bracketed_name -- NULL in -> NULL out
FROM dbo.customer;

SELECT STRING_ESCAPE(TRIM(first_name), 'json') AS json_safe_name -- NULL in -> NULL out
FROM dbo.customer;

SELECT order_id, ASCII(LEFT(TRIM(first_name), 1)) AS first_ascii -- NULL in -> NULL out
FROM dbo.customer;

SELECT order_id, UNICODE(LEFT(N'?' + TRIM(first_name), 1)) AS first_unicode -- NULL first_name -> + NULLs whole expr -> UNICODE(NULL)
FROM dbo.customer;

SELECT CHAR(65) AS char_from_code -- constant arg -> unaffected by NULL rows
FROM dbo.customer;

SELECT NCHAR(2309) AS nchar_from_code -- constant arg -> unaffected by NULL rows
FROM dbo.customer;

SELECT order_id, SOUNDEX(TRIM(last_name)) AS name_soundex -- NULL in -> NULL out
FROM dbo.customer;

SELECT DIFFERENCE(TRIM(first_name), 'Priya') AS phonetic_score -- NULL in -> 0 (exception, NOT NULL)
FROM dbo.customer;