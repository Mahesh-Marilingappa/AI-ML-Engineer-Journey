
---- OPERATORS --------

--- Logical operators: AND, OR, NOT

-- AND
select * from emp_table where age = 25

select * from emp_table where salary < 1000

select * from emp_table where age = 25 AND salary <= 1000

select * from emp_table where doj > '2024-01-01' AND department_id = 3

select * from emp_table where doj > '2024-01-01' AND department_id = 3 AND name is not null

--- OR

select * from emp_table where age = 23 OR salary > 1000

select * from emp_table where doj = '2023-09-08' OR (age > 23 AND salary > 1100)

--- NOT

select * from emp_table where NOT name = 'Max'
select * from emp_table where name != 'Max'
select * from emp_table where name <> 'Max'

--- 
-- =, < , > 


--- BETWEEN 

select * from emp_table where salary between 600 and 1200

select * from emp_table where doj between '2023-01-01' and '2025-01-01'

--- IN
select * from emp_table where name in ('Tim', 'Max', 'Tommy')

select * from emp_table where id in (3,6,2,8)


--- LIKE
	--> % : Zero, one or any number charecters
	--> _ : only one charecter

select * from emp_table where name = 'Arvid'

select * from emp_table where name LIKE 'A%'

select * from emp_table where name LIKE 'Pi%'

-- give me all employee details who's name ends with 'i'

select * from emp_table where name LIKE '%i'

-- letter 'a' in the second position of their name

select * from emp_table where name like '_a%'

--- letter 'e' in the third position of their name

select * from emp_table where name like '__e%'

select * from emp_table where name like '__x'