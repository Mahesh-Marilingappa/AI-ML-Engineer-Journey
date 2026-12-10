--- UNION : used to combine two or more queries outputs by 'not' allowing duplicates
--- UNION ALL: same as union, but it will allow duplicates
--- INTERSECT: gives you common records between the queries
--- EXCEPT: All records from query A except for which are present in query B

-- Definition: UNION combines the results of two or more SELECT statements into one result set and removes duplicate rows.


CREATE TABLE Employees_2024
(
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Employees_2025
(
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO Employees_2024
VALUES
(1, 'John', 'Bengaluru'),
(2, 'David', 'Hyderabad'),
(3, 'Priya', 'Mumbai');

INSERT INTO Employees_2025
VALUES
(4, 'Arun', 'Chennai'),
(5, 'Sneha', 'Bengaluru'),
(3, 'Priya', 'Mumbai');

SELECT * FROM Employees_2024;

SELECT * FROM Employees_2025;

SELECT EmployeeName, City
FROM Employees_2024

UNION

SELECT EmployeeName, City
FROM Employees_2025;


--- UNION ALL
--- UNION ALL also combines results from multiple SELECT statements, but it keeps duplicate rows.

SELECT EmployeeID, EmployeeName, City
FROM Employees_2024

UNION ALL

SELECT EmployeeID, EmployeeName, City
FROM Employees_2025;

-- Feature	UNION	UNION ALL
-- Combines results	Yes	Yes
-- Removes duplicates	Yes	No
-- Keeps duplicate rows	No	Yes
-- Performance	Usually slower	Usually faster
-- Typical use	Get distinct results	Preserve all records


-- Can we use different column names? Yes! The column names in the final result are taken from the first SELECT statement.
SELECT EmployeeName AS Name
FROM Employees_2024

UNION

SELECT EmployeeName AS StaffName
FROM Employees_2025;


--  INTERSECT – Find common records
--  Meaning: INTERSECT returns only the rows that exist in both SELECT results.
SELECT EmployeeID, EmployeeName, City
FROM Employees_2024

INTERSECT

SELECT EmployeeID, EmployeeName, City
FROM Employees_2025;

--  EXCEPT – Find records that are not common
--  EXCEPT returns rows from the first SELECT result that do not exist in the second SELECT result.

SELECT EmployeeID, EmployeeName, City
FROM Employees_2024

EXCEPT

SELECT EmployeeID, EmployeeName, City
FROM Employees_2025;



---- TEMPORARY TABLE -----

---> temp table are available as long as the session that they're created in is active.
---> temp tables are only available in the session that they're created in.


create table #students
( id int,
	name char(30),
	class char(20)
)

select  * from #students

insert into #students values(1,'A','X')

 
select * from #students

select * into students_permanent from #students

