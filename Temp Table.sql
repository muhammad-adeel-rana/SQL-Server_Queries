--Lec #66
--Tempory Table in SQL
--Local Temporary Table

CREATE TABLE #EMPData(
	id INT, [name] VARCHAR
	);

SELECT [name] 
FROM tempdb..sysobjects
WHERE [name] LIKE '%EMPData%';

ALTER TABLE #EMPData
ALTER COLUMN [name] VARCHAR(50);

INSERT INTO #EMPData 
VALUES (1, 'Ali'),
	(2, 'Asma'),
	(3, 'Kashif');

SELECT *
FROM #EMPData;

TRUNCATE TABLE #EMPData;
DROP TABLE #EMPData;

ALTER PROCEDURE SP_EmpData
AS
BEGIN
	CREATE TABLE #EMPData(
	id INT, [name] VARCHAR(50)
	);

	INSERT INTO #EMPData 
	VALUES (1, 'Ali'),
		(2, 'Asma'),
		(3, 'Kashif');

	SELECT *
	FROM #EMPData;
END

EXECUTE SP_EmpData;

--Lec #67
CREATE TABLE ##StdData(
	id INT, [name] VARCHAR(50)
	);

INSERT INTO ##StdData 
VALUES (1, 'Ali'),
	(2, 'Asma'),
	(3, 'Kashif');

SELECT *
FROM ##StdData;