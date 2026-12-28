-- SELECT * FROM sys.tables;
select * from customer;


Select concat(first_name,last_name) as Full_Name -- null concate with null --> return null 
from customer;


select *, concat(null,'Kavita') --as new_column --it is treated as hard coded string and new columns 
from customer; -- null conat eith string --> returns string


-- String literal (value) work in SINGLE QUOTES
SELECT * FROM dbo.customer WHERE first_name = 'PRIYA';

-- Delimited identifier (column/table name)
SELECT "first_name" FROM dbo.customer;   -- T-SQL (with QUOTED_IDENTIFIER ON)
SELECT [first_name] FROM dbo.customer;   -- Most common T-SQL style

-- NOT EQUAL OPERATOR
SELECT *
FROM customer
WHERE last_name <> 'Gokhale';


-- Use IN Operator for more then 2 values. 
SELECT *
FROM customer
WHERE first_name IN ('Kabir','Neha');


-- Use NOT IN Operator for more then 2 values. 
SELECT *
FROM customer
WHERE first_name NOT IN ('Bob');

-- Trimming, casing, and length
SELECT TRIM(first_name) AS clean_first -- removes leading and trailing spaces/chars
FROM dbo.customer;

SELECT LTRIM(first_name) AS ltrimmed_first -- removes leading spaces only
FROM dbo.customer;

SELECT RTRIM(last_name) AS rtrimmed_last -- removes trailing spaces only
FROM dbo.customer;

SELECT UPPER(TRIM(first_name)) AS upper_first -- converts text to uppercase
FROM dbo.customer;

SELECT LOWER(TRIM(last_name)) AS lower_last -- converts text to lowercase
FROM dbo.customer;

SELECT LEN(first_name) AS len_no_trailing_spaces -- counts chars while ignoring trailing spaces
FROM dbo.customer;

SELECT DATALENGTH(first_name) AS byte_length -- returns exact byte size including trailing spaces
FROM dbo.customer;


-- Slicing and searching
-- returns N characters
 SELECT LEFT(TRIM(first_name), 3) AS prefix_3 -- returns first N characters from left 
FROM dbo.customer;

SELECT RIGHT(TRIM(last_name), 3) AS suffix_3 -- returns last N characters from right
FROM dbo.customer;

-- SUBSTRING(column, position, len)
SELECT SUBSTRING(TRIM(first_name), 2, 4) AS mid_slice -- slices N characters from 1-based start
FROM dbo.customer;

-- returns the index(integer) of substring - finds starting position
SELECT CHARINDEX('.', first_name) AS dot_pos -- finds starting position of substring (0 if missing)
FROM dbo.customer;

-- returns the index(integer) PAT is for pettern
SELECT PATINDEX('%[^a-zA-Z ]%', TRIM(first_name)) AS special_pos -- finds first match for LIKE wildcard pattern
FROM dbo.customer; --anything that is not aphabet

-- Replacing, editing, reversing, repeating
-- replace(col, old_char, new_char)
SELECT first_name, REPLACE(TRIM(first_name), ' ', '_') AS underscored -- replaces all occurrences of substring
FROM dbo.customer;

-- Wohoo same property as replace but all at once.
-- the second and third pram must contain equal number of characters. if 3 old char then 3 old char.
SELECT 
first_name, TRANSLATE(TRIM(first_name), '-_', '  ') AS normalized_sep_ln,
last_name, TRANSLATE(TRIM(last_name), '-_.', '   ') AS normalized_sep_ln -- maps characters 1-to-1 in one pass
FROM dbo.customer;

-- first position - 2 elements and prefix with "XX"
SELECT STUFF(TRIM(first_name), 1, 2, 'XX') AS masked_start -- deletes N chars and inserts replacement
FROM dbo.customer;

SELECT  REVERSE(TRIM(last_name)) AS reversed_last -- reverses character order
FROM dbo.customer;

-- output 4 stars 
SELECT REPLICATE('*', 4) AS stars -- repeats string N times
FROM dbo.customer;

SELECT  SPACE(2) AS two_spaces -- returns N spaces
FROM dbo.customer;

-- Joining and splitting
-- CONCAT (element(separator), column1, columns 2)
SELECT CONCAT_WS(' ', NULLIF(TRIM(first_name), ''), NULLIF(TRIM(last_name), '')) AS full_name -- joins with delimiter and skips NULLs
FROM dbo.customer;

-- return all values in 1 single row
SELECT STRING_AGG(TRIM(first_name), ', ') WITHIN GROUP (ORDER BY order_id) AS customer_list -- aggregates rows into one delimited string
FROM dbo.customer
WHERE NULLIF(TRIM(first_name), '') IS NOT NULL;

SELECT c.order_id, s.value AS token, s.ordinal -- splits delimited string into rows with 1-based ordinal (SQL Server 2022+)
FROM dbo.customer AS c
CROSS APPLY STRING_SPLIT(TRIM(c.first_name), '-', 1) AS s
WHERE c.first_name LIKE '%-%';


-- Formatting, identifiers, JSON, code points, phonetics
-- 820.50	820.500
SELECT order_total, FORMAT(order_total, 'N3') AS formatted_amt -- formats values with .NET patterns (slow at scale)
FROM dbo.customer;


SELECT order_total, STR(order_total, 7, 8) AS str_amt -- legacy numeric-to-string with width and decimals
FROM dbo.customer;

-- return [PRIYA]
SELECT QUOTENAME(TRIM(first_name)) AS bracketed_name -- wraps identifier/token safely in delimiters
FROM dbo.customer;

SELECT STRING_ESCAPE(TRIM(first_name), 'json') AS json_safe_name -- escapes special characters for JSON
FROM dbo.customer;

SELECT order_id, ASCII(LEFT(TRIM(first_name), 1)) AS first_ascii -- returns ASCII code (0-255) for first char
FROM dbo.customer;

SELECT order_id, UNICODE(LEFT(N'?' + TRIM(first_name), 1)) AS first_unicode -- returns Unicode code point for NCHAR/NVARCHAR
FROM dbo.customer;

SELECT CHAR(65) AS char_from_code -- converts ASCII code back to character
FROM dbo.customer;

SELECT NCHAR(2309) AS nchar_from_code -- converts Unicode code point back to NCHAR
FROM dbo.customer;

SELECT order_id, SOUNDEX(TRIM(last_name)) AS name_soundex -- generates 4-char phonetic code for English-like names
FROM dbo.customer;

SELECT DIFFERENCE(TRIM(first_name), 'Priya') AS phonetic_score -- compares SOUNDEX similarity on 0-4 scale
FROM dbo.customer;


