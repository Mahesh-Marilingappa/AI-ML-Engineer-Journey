-------------- WINDOW FUNCTIONS ------------

-- Use Database
USE impulse_mart;
GO

-- Create Table
CREATE TABLE CustomerOrders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_first_name VARCHAR(50),
    customer_last_name VARCHAR(50),
    city VARCHAR(50),
    order_amount DECIMAL(10,2)
);
GO

INSERT INTO CustomerOrders
(order_id, order_date, customer_first_name, customer_last_name, city, order_amount)
VALUES
(1001, '2017-04-01', 'David', 'Smith', 'GuildFord', 10000.00),
(1002, '2017-04-02', 'David', 'Jones', 'Arlington', 20000.00),
(1003, '2017-04-03', 'John', 'Smith', 'Shalford', 5000.00),
(1004, '2017-04-04', 'Michael', 'Smith', 'GuildFord', 15000.00),
(1005, '2017-04-05', 'David', 'Williams', 'Shalford', 7000.00),
(1006, '2017-04-06', 'Paum', 'Smith', 'GuildFord', 25000.00),
(1007, '2017-04-10', 'Andrew', 'Smith', 'Arlington', 15000.00),
(1008, '2017-04-11', 'David', 'Brown', 'Arlington', 2000.00),
(1009, '2017-04-20', 'Robert', 'Smith', 'Shalford', 1000.00),
(1010, '2017-04-25', 'Peter', 'Smith', 'GuildFord', 500.00);
GO

select * from CustomerOrders

select city, count(order_id)
from CustomerOrders
group by city -- Group by chhanges the granulriy

--- granularity : the lower level of information a table can give

--- window functions performs the analytics without changing the granularity of the data

select *,
count(order_id) over(partition by city)
from CustomerOrders

--- Rank, Dense_rank, row_number, nTile

--- rank : It will skip the next rank incase of of ties

select *,
rank() over(partition by city order by order_amount desc) as rnk
from CustomerOrders

--- dense_rank : it will not skip the rank incasee ties

select *,
rank(), over(partition by city order by order_amount desc) as dns_rnk

Good night
rank() over(partition by city order by order_amount) as rnk,
DENSE_RANK()over(partition  by city order by order_amount desc) as  dns_rnk from CustomerOrders

--- row_number

select *,
ROW_NUMBER() over (partition by city order by order_amount ) row_num
from CustomerOrders

select *,
    ROW_NUMBER() over(partition by order_id order by order_date desc) rn
    from CustomerOrders

---SUB-QUERIES

select * 
from
    (select *,
            ROW_NUMBER() over(partition by order_id order by order_date desc) rn
      from CustomerOrders) mysrc
where rn = 1

select * 
from 
	(select *,
		row_number() over(partition by order_id order by order_date desc) rn
	from customerOrders) mySrc
where rn = 1


---- nTile : it is used to sample the data

select *,
	ntile(3) over(partition by city order by order_amount) three_tile
from CustomerOrders

select *,
	ntile(2) over(partition by city order by order_amount) three_tile
from CustomerOrders

--------
select *,
row_number() over(partition by city order by order_amount) row_num
from CustomerOrders

select city, count(*)
from CustomerOrders group by city

select count(*) from CustomerOrders

select *,
row_number() over(order by order_amount) row_num
from CustomerOrders



Select *, dense_rank() over(order by city desc)test1, rank() over(order by city desc)test2
from CustomerOrders