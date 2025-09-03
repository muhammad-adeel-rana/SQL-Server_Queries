--Lec #35
--Transactions With TRY CATCH in SQL
SELECT *
FROM employee;
--Commited Transaction
BEGIN TRY
BEGIN TRANSACTION
	INSERT INTO employee
	VALUES
		(7, 'jahanzaib', 8),
		(8, 'Aslam', 8),
		(9, 'Rashid', 8);
	COMMIT TRANSACTION
	PRINT 'Transaction Successfully Done';
END TRY
BEGIN CATCH
	ROLLBACK TRANSACTION
END CATCH

--Rollback Transaction
BEGIN TRY
BEGIN TRANSACTION
	INSERT INTO employee
	VALUES
		(7, 'jahanzaib', 8),
		(8, 18, 8),
		(9, 'Rashid', 8);
	COMMIT TRANSACTION
	PRINT 'Transaction Successfully Done';
END TRY
BEGIN CATCH
	ROLLBACK TRANSACTION
	PRINT 'Transaction Failed';
	SELECT ERROR_MESSAGE() [Error Message];
END CATCH