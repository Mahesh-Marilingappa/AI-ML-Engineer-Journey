----- TRANSACTION CONTROL ---------

---- BEGIN TRANSACTION : starting the control on transaction
		--- ROLLBACK TRANSACTION : undo what you have done
		--- COMMIT TRNSACTION : makes the transaction permenant
select * from CustomerOrders
ALTER TABLE CustomerOrders DROP CONSTRAINT PK__Customer__465962297F963E2E

begin transaction
insert into CustomerOrders values(1010, '2025-09-08', 'Tim','Max', 'NY', 1000)

select * from CustomerOrders

rollback transaction

select * from CustomerOrders

---
begin transaction
insert into CustomerOrders values(1010, '2025-09-08', 'Tim', 'Maxime', 'NY', 1000)

commit transaction

select * from CustomerOrders

---

---- EXCEPTION HANDLING

---- Two types of exception:
							--- Compile time exception : incorrect syntax, table/column/object not found
							--- run time exception : occures at server --> network not available, divide by zero

--- TRY : the orginal logi in try block
--- CATCH: only executes if inase something fails in TRY.

select 3/0

begin try
		print 'excecuting TRY'
		select 10/0 --- Erroor
		print 'execitomg try  is finished'
end try

begin catch
		print 'something went wrong in TRY'
		print error_message()
		print 'executing try is finished'
end catch


BEGIN TRY
    SELECT 10/0;
END TRY
BEGIN CATCH
    SELECT 
        ERROR_NUMBER()  AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_LINE()    AS ErrorLine;
END CATCH

--------


BEGIN TRY
	print 'begining TRY'
	begin transaction
	update CustomerOrders set order_amount = 200/2 where order_id = 1003
	update CustomerOrders set order_amount = 100/0 where order_id = 1003 -- error is expected
	update CustomerOrders set order_amount = 200*3 where order_id = 1003
	commit transaction
	print 'commit transaction executed'
END TRY
BEGIN CATCH
	print 'begin CATCH'
	print concat('error_message_is: ', error_message())
	print concat('error line is: ', error_line() )
	rollback transaction
	print 'rollback executed'
END CATCH

------
BEGIN TRY
	print 'begining TRY'
	begin transaction
	update CustomerOrders set order_amount = 200/2 where order_id = 1003
	update CustomerOrders set order_amount = 100/1 where order_id = 1003 -- error is NOT expected
	update CustomerOrders set order_amount = 200*3 where order_id = 1003
	commit transaction
	print 'commit transaction executed'
END TRY
BEGIN CATCH
	print 'begin CATCH'
	print concat('error_message_is: ', error_message())
	print concat('error line is: ', error_line() )
	rollback transaction
	print 'rollback executed'
END CATCH