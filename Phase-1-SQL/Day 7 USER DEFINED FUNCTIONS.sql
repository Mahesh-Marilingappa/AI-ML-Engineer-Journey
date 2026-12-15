------ USER DEFINED FUNCTIONS ------
--- scalar valued function

select * from CustomerOrders

select *,
		order_amount*(10.0/100) as discounted_amount
from CustomerOrders

select *,
	dbo.calculate_discounted_amount(order_amount, 12.5) as discounted_amount
from CustomerOrders


select dbo.calculate_discounted_amount(1200, 13.5)

--- Table valued function
select * from city_wise_data('Arlington')

---
drop function dbo.calculate_discounted_amount