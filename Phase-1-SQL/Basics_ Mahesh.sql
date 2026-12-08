--- SQL: STRUCTURED QUERY LANGUAGE


---> how are you??? -- following the english grammer
----> you are how ?? --- not gramatically correct

---> SYNTAX: set of rules we follow in prog lang


--- tablular (table) manner: table, column and rows

CREATE DATABASE impulse_mart

CreaTE DataBaSE test_db

--- MS SQL SERVER is case insensitive

--- OPTION:A
USE impulse_mart

-- OPTION:B ---> choose the database from top left corner drop down


CREATE DATABASE my_new_db


--- DATA TYPES: 
-- nature of the data --> 
		-- NUMBER
		-- ALPHNUMERIC (numbers+alphbets+specialCharecters)
		-- DATE

--- decimal(s,d) --> 120900.53 --> decimal(8,2)

--- char(s) --> char(10) --> server will reserve the memory(block the memory) to store 10 charecters worth of values
--- varchar(s)--> varchar(10)
				--> server will unserstand we might need 10 charecter worth of storage. the memoery will be allocated
						-- when there is a requirement. 

---- MICROSOFT ---> char(10) ---> 10 charecters worth of storage will be reserved
				--> varchar(10) --> 9 charecters worth of storage is used

--- char(s) --> fast but might waste storage
--- varchar(s) ---> comparatively slow but saves storage

--- default date format: YYYY-MM-DD : 2026-01-31


CREATE TABLE employees(
id int,
name varchar(30),
department char(5),
age tinyint,
doj DATE,
salary decimal(8,2)
)


select id, name, salary from employees

select * from employees


--- LET's insert some data into the table


INSERT INTO employees(id, name, department, age, doj, salary)
VALUES(1, 'John', 'SALES', 23, '2022-01-01', 1000.56)

select * from employees

insert into employees (id, name, department, doj, salary)
values(1, 'shreya', 'sales', '2024-01-01', 1000.00)

--- NULL: void/nothing

--- CONSTRAINTS: set of rules that we can apply on columns of a table
		--- PRIMARY KEY (values must not null and always unique)
		--- UNIQUE (values must be unique)
		--- NOT NULL (values must not be null)
		--- CEHCK (checking for a logical condition: age>=18)
		--- DEFAULT
		--- FOREIGN KEY(ability to link one table with another)

---- employees (id, name, department_id)
---- department(dept_id, name, manager_id)


create table department(
dept_id int primary key,
name varchar(30),
manager_id int
)

create table emp_table(
id int primary key,
name varchar(100) default 'NameNotAvailable',
doj date not null,
age tinyint check(age>=18),
department_id int foreign key references department(dept_id),
salary int default 0,
id_proof varchar(40) unique
)

select * from department
select * from emp_table

insert into emp_table(id, name, doj, age, department_id, salary, id_proof)
values(1, 'Tim', '2023-09-08', 21, 1, 1000, 'DL001')

insert into department(dept_id, name, manager_id)
values
(1, 'Accounts', 10),
(2, 'Sales', 11),
(3, 'Admin', 12)

-----

select * from emp_table

insert into emp_table
values(1, 'Max', '2024-01-09', 23, 2, 900, 'DL002') --- ERROR: PK

insert into emp_table
values(2, 'Max', '2024-01-09', 23, 2, 900, 'DL002') -- FIX

----

insert into emp_table(id, doj, age, department_id, salary, id_proof)
values(3, '2024-09-08', 25, 3, 1000, 'DL003')

select * from emp_table

insert into emp_table(id, name, doj, age, department_id, salary, id_proof)
values(4, null,'2024-09-08', 25, 3, 1000, 'DL004') --- default value will take place only if user is not interviening

-----

insert into emp_table
values(5, 'Lando', null, 34, 3, 1200, 'DL005') --- ERROR: not null constraint

insert into emp_table
values(5, 'Lando', '2022-03-01', 34, 3, 1200, 'DL005')

----

insert into emp_table
values(6, 'Arvid', '2026-01-01', 17, 1, 1000, 'DL006') -- ERROR

insert into emp_table
values(6, 'Arvid', '2026-01-01', 18, 1, 1000, 'DL006')

select * from emp_table


---

insert into emp_table
values(7, 'Piere', '2022-09-02', 25, 3, 400, 'DL006') -- ERROR
insert into emp_table
values(7, 'Piere', '2022-09-02', 25, 3, 400, 'DL007')

--- can we have nulls in UNIQUE constraint column ?? -->  YES

insert into emp_table
values(8, 'Piere', '2022-09-02', 29, 3, 500, null)

--- if yes, how many nulls can be present ?? ---> ONLY ONE
select * from emp_table

insert into emp_table
values(9, 'Piere', '2022-09-02', 29, 3, 500, null)


insert into emp_table
values(9, 'Piastri', '2022-09-02', 29, 3, 500, 'rgd')


insert into emp_table
values(10, 'Armani', '2022-09-02', 29, 3, 500, 'dfg')


insert into emp_table
values(11, 'Opel', '2022-09-02', 29, 3, 500, 'fg')
--------------------------------------------------------------------------------------------------------

-- WHERE 

select * from emp_table

select name, doj, age from emp_table WHERE salary = 1000

select * from emp_table where age > 25

select * from emp_table where id_proof is null
select * from emp_table where id_proof is not null

---- UPDATE

select * from emp_table where id = 3

UPDATE emp_table SET name = 'Oscar' where id = 3

--- update id_proof of Piere who is 29 years old to 'DL008'

select * from emp_table where id = 8

UPDATE emp_table SET id_proof = 'DL008' where id = 8


select * from emp_table where name = 'Piere' AND age = 29

----- ALTER

select * from emp_table

-- add a column to an existing table

ALTER TABLE emp_table ADD city varchar(40)


-- If there is constraint on a column, then we need to drop the constratint first.

-- drop a constraint

ALTER TABLE emp_table DROP CONSTRAINT DF__emp_table__name__3B75D760

-- remove/drop a column

ALTER TABLE emp_table DROP COLUMN id_proof


--- ALTER the datatype of an eixsting column

ALTER TABLE emp_table alter column city varchar(60)

--- number --> alphanumeric ---> YES
--- alphanumeric ---> number ----> NO

--- 

select * from emp_table

ALTER TABLE emp_table alter column name int

--- DELETE, TRUNCATE, DROP

--- DELETE: remove the records/row from a table conditionally (i.e using where clause)
--- TRUNCATE: remves the records/rows froma table unconditionally (empty table will be available)
--- DROP: deletes the table all togther --> table and the data in it vanishes.

select * from employees

delete from employees where age = 23

truncate table employees 

drop table employees