---- Day 4
----- GROUP BY ------

--- step1: seggregation (divide/group)
--- step2: aggregation (mathematical operation)
CREATE TABLE employeeDetails (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    gender VARCHAR(10),
    salary INT,
    department VARCHAR(50)
);

INSERT INTO employeeDetails (id, name, gender, salary, department) VALUES
(1, 'David', 'Male', 5000, 'Sales'),
(2, 'Jim', 'Male', 6000, 'Finance'),
(3, 'Kate', 'Female', 7500, 'IT'),
(4, 'Will', 'Male', 6500, 'HR'),
(5, 'Shane', 'Female', 5500, 'Marketing'),
(6, 'Shed', 'Male', 8000, 'Sales'),
(7, 'Vik', 'Male', 7200, 'Finance'),
(8, 'Vince', 'Female', 6600, 'IT'),
(9, 'Jane', 'Female', 5400, 'HR'),
(10, 'Laura', 'Female', 6300, 'Marketing'),
(11, 'Mac', 'Male', 5700, 'Sales'),
(12, 'Pat', 'Male', 7000, 'Finance'),
(13, 'Julie', 'Female', 7100, 'IT'),
(14, 'Elice', 'Female', 6800, 'HR'),
(15, 'Wayne', 'Male', 5000, 'Marketing');

---> count, sum, min, max, avg
select * from employeeDetails

--- count of all employees per department
select department, count(id)
from employeeDetails group by department 


--- sum of salary per department

select department, sum(salary) as sum_of_sal
from employeeDetails group by department

select department, sum(salary) sum_of_sal
from employeeDetails group by department


--- give count of employees and sum of salary per gender ?


select gender,count(id) as cnt_of_emps, sum(salary) as sum_of_sal
from employeeDetails group by gender


select department, gender, count(id)
from employeeDetails
group by department, gender

select department, gender, 
count(id) cnt_of_emps,
sum(salary) total_sal,
min(salary) min_sal,
max(salary) max_sal,
avg(salary) avg_sal
from employeeDetails
group by department, gender


--- HAVING : used to filter the output of group by

select * from employeeDetails

select department, avg(salary) avg_sal
from employeeDetails
where gender = 'Male'
group by department
HAVING avg(salary) > 5000

--- having will not recognise columns derived in select statement

--- ORDER BY 

--- if there is PK, the data is by default sorted by PK column. 
---								Otherwise, it sorted by order of insertion

select * from employeeDetails order by name

select * from employeeDetails order by name desc

select * from employeeDetails order by department, salary


---- ORDER OF SEQUENCE IN QUERY EXECUTION

select department, avg(salary) avg_sal
from employeeDetails
where gender = 'Male'
group by department
HAVING avg(salary) > 5000
ORDER BY avg_sal


---> FROM --> WHERE --> GROUP BY --> HAVING --> SELECT --> ORDER BY

