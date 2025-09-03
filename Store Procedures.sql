--Lec #18
--Stored Procedures
SELECT * FROM actor;
CREATE PROCEDURE sp_get_actors
AS
BEGIN
SELECT * FROM actor;
END

sp_get_actors;
EXEC sp_get_actors;
EXECUTE sp_get_actors;


--Stored Procedure with one parameter
CREATE PROCEDURE sp_get_actor_by_id
@id INT
AS 
BEGIN 
SELECT * FROM actor WHERE actor_id = @id;
END

EXECUTE sp_get_actor_by_id 3;


--Stored Procedure with two parameter
CREATE PROCEDURE sp_get_city
@city_id INT,
@country_id INT
AS 
BEGIN 
SELECT * FROM city WHERE city_id = @city_id AND country_id=@country_id;
END

EXECUTE sp_get_city 3, 101 ;


--Alteration with Stored Procedure
ALTER PROCEDURE sp_get_actors
AS
BEGIN
SELECT CONCAT_WS(' ', first_name, last_name) "Name" FROM actor;
END

EXECUTE sp_get_actors;

--If to see that how a procedure was made
EXECUTE sp_helptext sp_get_actors;

DROP PROC sp_get_actors;

--WITH ENCRYPTION
ALTER PROCEDURE sp_get_city
@city_id INT,
@country_id INT
WITH ENCRYPTION
AS 
BEGIN 
SELECT * FROM city WHERE city_id = @city_id AND country_id=@country_id;
END

EXECUTE sp_get_city 3, 101 ;

EXECUTE sp_helptext sp_get_city;

ALTER PROCEDURE sp_get_city
@city_id INT,
@country_id INT
AS 
BEGIN 
SELECT * FROM city WHERE city_id = @city_id AND country_id=@country_id;
END

EXECUTE sp_helptext sp_get_city;


--LEC #20
--Stored Procedure with Output Parameter
SELECT table_name FROM INFORMATION_SCHEMA.TABLES;
SELECT * FROM patient;

CREATE PROCEDURE spGetPatientByGender
@gender varchar(50),
@employee_count INT OUTPUT
AS
BEGIN 
SELECT @employee_count = COUNT(*) FROM patient
WHERE gender = @gender
END

DECLARE @total_patient INT 
EXECUTE spGetPatientByGender 'female', @total_patient OUTPUT
SELECT @total_patient;