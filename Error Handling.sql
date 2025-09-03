--Error Handling
--Try/Catch Error Handling

BEGIN TRY
    SELECT 10 / 0;
END TRY
BEGIN CATCH
    PRINT 'Error Message: ' + ERROR_MESSAGE();
END CATCH;

SELECT table_name 
FROM INFORMATION_SCHEMA.TABLES;


CREATE PROCEDURE my_proc
AS
BEGIN
BEGIN TRY
	UPDATE employee
	SET manger_id = 'ali'
	WHERE emp_id = 3;
END TRY
BEGIN CATCH
	--PRINT 'Error Message '  + ERROR_MESSAGE();
	SELECT
		ERROR_NUMBER() [Error Number],
		ERROR_SEVERITY() [Error Severity],
		ERROR_STATE() [Error State Number],
		ERROR_PROCEDURE() [Error Procedure],
		ERROR_LINE() [Error on Line],
		ERROR_MESSAGE() [Error Message]
END CATCH;
END
