------- FUNCTIONS ------

--- SYSTEM DEFINED FUNCTIONS
	--- STRING FUNCTIONS
	--- MATH FUNCTIONS
	--- DATE FUNCTIONS
	--- WINDOW FUNCTIONS
--- USER DEFINED FUNCTIONS
	-- SCALAR VALUED FUNCTION
	-- TABLE VALUED FUNCTION

-- Create the table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(100),
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(10),
    zip_code VARCHAR(10)
);

-- Insert the 12 rows from your screenshot
INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code) 
VALUES
(1, 'Debra', 'Burks', NULL, 'debra.burks@yahoo.com', '9273 Thorne Ave.', 'Orchard Park', 'NY', '14127'),
(2, 'Kasha', 'Todd', NULL, 'kasha.todd@yahoo.com', '910 Vine Street', 'Campbell', 'CA', '95008'),
(3, 'Tameka', 'Fisher', NULL, 'tameka.fisher@aol.com', '769C Honey Creek St.', 'Redondo Beach', 'CA', '90278'),
(4, 'Daryl', 'Spence', NULL, 'daryl.spence@aol.com', '988 Pearl Lane', 'Uniondale', 'NY', '11553'),
(5, 'Charolette', 'Rice', '(916) 381-6003', 'charolette.rice@msn.com', '107 River Dr.', 'Sacramento', 'CA', '95820'),
(6, 'Lyndsey', 'Bean', NULL, 'lyndsey.bean@hotmail.com', '769 West Road', 'Fairport', 'NY', '14450'),
(7, 'Latasha', 'Hays', '(716) 986-3359', 'latasha.hays@hotmail.com', '7014 Manor Station Rd.', 'Buffalo', 'NY', '14215'),
(8, 'Jacquline', 'Duncan', NULL, 'jacquline.duncan@yahoo.com', '15 Brown St.', 'Jackson Heights', 'NY', '11372'),
(9, 'Genoveva', 'Baldwin', NULL, 'genoveva.baldwin@msn.com', '8550 Spruce Drive', 'Port Washington', 'NY', '11050'),
(10, 'Pamelia', 'Newman', NULL, 'pamelia.newman@gmail.com', '476  Ave.', 'Monroe', 'NY', '10950'),
(11, 'Virgie', 'Wiggins', NULL, 'virgie.Wiggins@gmail.com', '76 Chestnut Ave.', 'CE', 'NY', '13650'),
(12, 'Venita', 'Daniel', NULL, 'Venita.Daniel@gmail.com', '66 Broadway Ave.', 'Broadway', 'NY', '18750');

-------------- STRING FUNCTIONS ---------------
--- LEN
select * from customers 

select first_name, len(first_name) as Length_of_first_name from customers

select *, len(first_name) as lenth_of_first_name from customers

select *, len(first_name) as lenth_of_first_name, 'customer' as table_name from customers

select 'customer' as table_name

select 2+4
select 6*3

select len('MS SQL SERVER')
SELECT LEN('Mahesh Bhandhari')

--- CONCAT
select *, concat(first_name, ' ', last_name) as FUll_name from customers

--- derive full_name column based on this format. ex: Burks, Debra

select *,
        concat(last_name, ',',first_name)
from customers

-- CONCAT_WS
-- coupon --> Last_name+email+zipcode+state+customer_id

select *,
        CONCAT_WS('+', last_name, email, zip_code, state, customer_id) as coupon_code
from customers

---- REPLACE
select *,
         replace(email, 'yahoo', 'google') as new_email
from customers

alter table customers add new_email varchar(200)

select * from customers

update customers set new_email = REPLACE(email,'yahoo','google')

select * from customers

--Reverse
select *, reverse(last_name) from customers

select REVERSE('Mahesh')

--- palindrome

select reverse('MADAM')

------ UPPER & LOWER
select *, LOWER(first_name), upper(last_name)
from customers

--- display full name in this format: BURKS, debra
select *,
    concat(upper(last_name), ',', lower(first_name)) from customers

create table student(id int, name char(20), department char(20))

insert into student
values(1, ' JOHN ', ' CS'),
(2, 'RICK', 'EC '),
(3, ' MAX', ' IT ')

select * from student where trim(name) = 'JOHN'

---- SUBSTRING
	--- 1st parameter: the column/value that we want to work with.
	--- 2nd parameter: from which position do we begin the extraction
	--- 3rd parameter: from the position of extraction, how many number of charecters do we consider


select 'Albertson', substring('Albertson', 1, 6)
--- extract 'son' from 'Albertson'
select 'Albertson', substring('Albertson',7,3)

select *,
substring(upper(city), 1, 3) city_code
from customers

---- ASCII

select ascii('A') -- 65

select ascii('&') -- 38

select ascii('MS SERVER') ---> M-->77

select ascii('9') -- 57


--- CHAR

select char(38)

select char(99)


select char(ascii('X'))

select ascii ('&') as [ascii_for_&]


----- MATH FUNCTIONS -----------
-- count, sum, min, max, avg....
--- log10

select log10(1000)

select log(10)

---- square ---> x ^ 2
select square(9)

--- power ---> x ^ n
select power(6, 4)

---- ABS ---> -10 --> 10
select abs(-10)

select abs(+20)

select abs(34.78)

--- round, ceiling, floor
---> 2.74637 --> round off to 2 decimal places --> 2.75
select round(2.74637, 2)

select round(43.36, 0)

select ceiling(43.36)

select floor(45.99)

----- Date functions --------

--- yyyy-MM-dd
--- yyyy-MM-dd hh:mm:ss.mmm

-- getdate()
select getdate()

-- day, month, year

select month(getdate())

select * from borrows


select *,
day(borrowDate) brought_day,
month(borrowDate) brought_month,
year(borrowDate) brought_year
from borrows

select *,
day(returnDate) Return_day,
month(returnDate) Return_month,
year(returnDate) Return_Year
from borrows

select getdate()

select month(getdate())

select year(getdate())

--- give me count of borrows at day of the broughtDate level ????
select * from borrows

select 
day(borrowDate) day_of_borrow, 
count(borrowId) cnt_of_borrows
from borrows
group by day(borrowDate)
order by day_of_borrow

---- DATEADD

select dateadd(dd, 4, '2025-09-05')

select *, dateadd(dd, 30, borrowDate) extended_deadLine from borrows

select DATEADD(MM, 3, getdate()) Three_months_from_now

select dateadd(yyyy, 2, getdate()) two_years_from_now

--- add 4 days, 3 months and 1 year to the current date ???
select dateadd(yyyy, 1,
                dateadd(mm, 3,
                        dateadd(dd,4, getdate())))



-- datediff
select datediff(dd, '2025-09-08', '2027-04-01')

select * from borrows

select datediff(dd,borrowDate, returnDate) duration_of_return
from borrows

---- FORMAT (formatting of date)

select FORMAT (GETDATE(), 'dd/MM/yyyy')

select format(getdate(), 'MM-dd-yyyy')

select format(getdate(), 'MMM-dd-yyyy')

select format(getdate(), 'MMMM-dd-yyyy')

select format(getdate(), 'dd_MM_yyyy')


----- DATEPART

select datepart(dd, getdate())

select datepart(quarter, getdate())

select datepart(HOUR, GETDATE())

select datepart(minute, getdate())

select datepart(DY, getdate())

select datepart(DY, getdate()) as day_of_the_year

select datepart(DW, getdate()) as day_of_the_week

--- DATENAME
select datename(weekday, getdate())

select datename(month, getdate())
