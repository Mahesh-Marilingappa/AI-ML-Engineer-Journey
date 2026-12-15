---Scalar-Valued Function

create function calculate_discounted_amount(@amount decimal(10,2), @discount decimal(5,2))
returns decimal(10,2)
as 
begin
	return @amount*(@discount/100)
end

--------- EXECUTE THE BELOW IN A NEW QUERY WINDOW ---------

select *,
	dbo.calculate_discounted_amount(order_amount, 12.5) as discounted_amount
from CustomerOrders

select dbo.calculate_discounted_amount(1200, 13.5)

---- decimal(s,d) ---> decimal(5,2) --> xxx.xx ---> 100.00 %


create function calculate_discountedamount(@amount decimal(10,2) , @discount decimal(5,2))
returns decimal(10,2)
as
begin
 return @amount*(@discount/100)
 end