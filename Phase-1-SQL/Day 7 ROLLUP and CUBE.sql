--- ROLLUP and CUBE

select * from employeeDetails

select gender, count(id) cnt
from employeeDetails
group by gender

select gender, count(id) cnt
from employeeDetails
group by rollup(gender)

select coalesce(gender, 'TOTAL') as gender,
count(id) cnt
from employeeDetails
group by rollup(gender)

-----
select
coalesce(gender, 'ALL gender') gender,
coalesce(department, 'ALL department') department,
count(id) cnt
from employeeDetails
group by rollup(gender, department)

-----

select 
coalesce(gender, 'All Gender') gender,
coalesce(department, 'All department') department,
count(id) cnt
from employeeDetails
group by cube(gender, department)
order by gender desc, department


select count(id) from employeeDetails