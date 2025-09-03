--Lec#4-5
--Select Keyword
SELECT table_name
FROM INFORMATION_SCHEMA.TABLES
WHERE table_type = 'BASE TABLE';

SELECT name
FROM sys.tables;

-- SELECT Keyword
SELECT * FROM Order_Product;
SELECT orderID "Order ID", Quantity FROM Order_Product;
SELECT orderID "Order ID", Quantity FROM Order_Product WHERE OrderID = 4; 

SELECT orderID "Order ID", Quantity FROM Order_Product WHERE OrderID=4 or OrderID = 10;

-- ORDER BY Keyword
SELECT * FROM customers ORDER BY CustomerName;
SELECT * FROM customers ORDER BY CustomerName ASC;
SELECT * FROM customers ORDER BY CustomerName DESC;

SELECT CustomerName "Customer Name" FROM Customers WHERE CustomerID = 4;

SELECT * FROM customers
ORDER BY CustomerName, City;

SELECT * FROM customers
ORDER BY CustomerName ASC,  City DESC;

--LIKE Operator
SELECT * FROM Customers WHERE CustomerName LIKE 'A%';
SELECT * FROM Customers WHERE CustomerName LIKE '%S';
SELECT * FROM Customers WHERE CustomerName LIKE 'A_________';
SELECT * FROM Customers WHERE CustomerName LIKE '[A-P]%';

SELECT * FROM Customers WHERE CustomerName LIKE '_C%';
SELECT * FROM Customers WHERE CustomerName LIKE 'A%S';

-- Between Operator
SELECT * FROM ORDERS WHERE OrderTotal BETWEEN 0 and 1000; 

--TOP Operator
SELECT TOP 5 * FROM ORDERS WHERE OrderTotal BETWEEN 0 and 1000; 

--Percent Operator
SELECT TOP 10 PERCENT * FROM ORDERS WHERE OrderTotal BETWEEN 0 and 1000; 

--Distinct Operator
SELECT distinct OrderTotal from ORDERS;
SELECT * FROM ORDERS;

--IN Operator
SELECT * FROM ORDERS WHERE CustomerID IN (5, 4);

--NOT IN Operator
SELECT * FROM ORDERS WHERE CustomerID NOT IN (5, 4);

--ALIAS COMMAND
SELECT t_id AS "Teacher ID",
	t_name AS "Teacher Name"
	FROM teacher_tbl;

SELECT t_id "Teacher ID",
	t_name "Teacher Name"
	FROM teacher_tbl;

------------------------------------------------------------------------------------------------------------------------------
--Lec 13
USE SampleDatabase;
--UNION
SELECT * FROM football_player
UNION
SELECT * FROM hockey_player

--UNION ALL
SELECT * FROM football_player
UNION ALL
SELECT * FROM hockey_player

INSERT INTO football_player (id, [name], age, height) VALUES
	(6, 'Waseem Ahmed', 47, 1.72);

--INTERSECT
SELECT * FROM football_player
INTERSECT
SELECT * FROM hockey_player

--MINUS EXCPET
SELECT * FROM football_player
EXCEPT
SELECT * FROM hockey_player

------------------------------------------------------------------------------------------------------------------------------

--Lec 14 GROUP BY and Aggregating functions
SELECT * FROM Employee;

--SUM Function
SELECT SUM(Salary) "Total Salary" FROM Employee;

ALTER TABLE employee ALTER COLUMN salary INT NOT NULL;

--Max Function
SELECT MAX(Salary) "Maxium Salary" FROM Employee;

--Min Function
SELECT MIN(Salary) "Minimum Salary" FROM Employee;

--AVG Function
SELECT AVG(Salary) "AVERAGRE Salary" FROM Employee;

--COUNT Function
SELECT COUNT(*) "Total Salaries" FROM Employee;

--GROUP BY FUNCTION
SELECT empdpt "Employee Department", SUM(Salary) "Total Salaries According to Departments"
	FROM employee
	GROUP BY EmpDpt;

------------------------------------------------------------------------------------------------------------------------------

USE sakila;
SELECT * FROM payment;

--Lec #15
--HAVING Clause
SELECT release_year "Release Year", SUM(rental_rate) "Total Rental Rate per Year"
    FROM film 
    GROUP BY release_year
    HAVING SUM(rental_rate) >= 1000;

SELECT customer_id "Customer ID", SUM(amount) "Total Amount spent By Customer"
    FROM payment
    WHERE customer_id <= 10
    GROUP BY customer_id
    HAVING SUM(amount) > 100;

SELECT customer_id "Customer ID", SUM(amount) "Total Amount spent By Customer"
    FROM payment
    GROUP BY customer_id
    HAVING customer_id < 100 
    AND SUM(amount) > 100;

--HAVING is slower than WHERE clause and should be avoided.

------------------------------------------------------------------------------------------------------------------------------

--Lec #16
--CUBE and Roll-Up Commands
SELECT TOP 10 * FROM customer_list;
SELECT TOP 10 * FROM film_actor;
SELECT TOP 10 * FROM rental;
SELECT TOP 10 * FROM film_list;
SELECT TOP 10 * FROM staff_list;
SELECT TOP 10 * FROM sales_by_store;
SELECT TOP 10 * FROM sales_by_film_category;
SELECT TOP 10 * FROM actor;
SELECT TOP 10 * FROM country;
SELECT TOP 10 * FROM city;
SELECT TOP 10 * FROM [address];
SELECT TOP 10 * FROM [language];
SELECT TOP 10 * FROM category;
SELECT TOP 100 * FROM customer;
SELECT TOP 10 * FROM film;
SELECT TOP 10 * FROM film_actor;
SELECT TOP 10 * FROM film_category;
SELECT TOP 10 * FROM film_text;
SELECT TOP 10* FROM inventory;
SELECT TOP 10 * FROM staff;
SELECT TOP 10 * FROM store;
SELECT TOP 10 * FROM payment;



SELECT * FROM film_list;

SELECT price "Price", AVG(length) "Avg length of film B/O Price"
    FROM film_list
    GROUP BY price;

SELECT category , rating, AVG(price) "Avg price of film B/O Category and rating"
    FROM film_list
    GROUP BY category, rating;

--Using CUBE clause
SELECT category , rating, AVG(price) "Avg price of film B/O Category and rating"
    FROM film_list
    GROUP BY CUBE(category, rating);

--or
SELECT category , rating, AVG(price) "Avg price of film B/O Category and rating"
    FROM film_list
    GROUP BY category, rating WITH CUBE;

--ROLLUP Command
SELECT category , rating, AVG(price) "Avg price of film B/O Category and rating"
    FROM film_list
    GROUP BY ROLLUP(category, rating);

SELECT category , rating, AVG(price) "Avg price of film B/O Category and rating"
    FROM film_list
    GROUP BY category, rating WITH ROLLUP;


SELECT category , AVG(price) "Avg price of film B/O Category and rating"
    FROM film_list
    GROUP BY category WITH ROLLUP;

SELECT category , AVG(price) "Avg price of film B/O Category and rating"
    FROM film_list
    GROUP BY category WITH CUBE;

------------------------------------------------------------------------------------------------------------------------------

--Lec #17 
--GOUPING SETS
SELECT rental_duration, [length], SUM(rental_rate)
    FROM film
    GROUP BY GROUPING SETS(
        (rental_duration, [length]),
        (rental_duration),
        ([length]),
        ()
    ) ORDER BY GROUPING(rental_duration), GROUPING([length]);

--With Union
SELECT rental_duration, [length], SUM(rental_rate)
    FROM film
    GROUP BY rental_duration, [length]
 
UNION ALL

SELECT rental_duration, NULL, SUM(rental_rate)
    FROM film
    GROUP BY rental_duration

UNION ALL

SELECT NULL, NULL, SUM(rental_rate)
    FROM film
    GROUP BY ();

------------------------------------------------------------------------------------------------------------------------------

USE hospital_db;
SELECT * FROM doctor;
SELECT * FROM medical_record;
-- Lec #22
--VIEWS
--Column Level Security
CREATE VIEW vw_patient AS
SELECT 
    A.patient_id AS patient_id_from_patient,
    CONCAT_WS(' ', A.first_name, A.last_name) AS full_name,
    B.visit_date,
    B.diagnosis,
    B.notes
FROM 
    patient A
INNER JOIN 
    medical_record B ON B.patient_id = A.patient_id;

SELECT * FROM vw_patient;


ALTER VIEW vw_patient AS
SELECT 
    A.*,
	B.diagnosis,
	B.visit_date,
	B.notes
FROM 
    patient A
INNER JOIN 
    medical_record B ON B.patient_id = A.patient_id;

SELECT * FROM vw_patient;

--Row Level Security
CREATE VIEW vw_doctor AS
SELECT 
	A.*,
	B.diagnosis,
	B.visit_date,
	B.notes
FROM 
	doctor A
INNER JOIN 
	medical_record B ON A.doctor_id = B.doctor_id
WHERE 
	specialty = 'Neurologist';

SELECT * FROM vw_doctor;

EXECUTE sp_helptext vw_doctor;

--ALTERATION
ALTER VIEW vw_doctor AS
SELECT 
	A.*,
	B.diagnosis,
	B.visit_date,
	B.notes
FROM 
	doctor A
INNER JOIN 
	medical_record B ON A.doctor_id = B.doctor_id
WHERE 
	specialty = 'Neurologist' OR
	specialty = 'Cardiologist';

DROP VIEW view_name;

--INSERTION
CREATE VIEW vw_patient1 AS 
SELECT 
	* 
FROM
	patient;

SELECT * FROM vw_patient1;

INSERT INTO vw_patient1 
VALUES
	('Hasan', 'Ali', 'male', '2000-06-27', '03324384783', 'Mianwali')
	;
	
--Updation
UPDATE vw_patient1 
SET
	first_name = 'Hassan'
WHERE
	patient_id = 21;

--Deletion
DELETE FROM vw_patient1
WHERE
	patient_id = 21;

------------------------------------------------------------------------------------------------------------------------------

--LEC #23
--SUB Queries
USE sakila;

SELECT * 
FROM film
WHERE film_id IN
	(SELECT film_id
	FROM film
	WHERE rental_rate = 0.99
	);

SELECT * 
FROM film
WHERE film_id IN
	(SELECT film_id
	FROM film
	WHERE rental_rate = 0.99 AND
		rental_duration = 6
	);

--Updation with Sub Queries
UPDATE film 
SET replacement_cost = replacement_cost + 2
WHERE film_id IN(
	SELECT film_id
	WHERE rental_duration >= 5
	);

SELECT * FROM film;

--Deletion with Sub Queries
USE hospital_db;

DELETE FROM patient
WHERE patient_id IN(
	SELECT patient_id 
	FROM patient
	WHERE address = 'Gujranwala'
	);

SELECT * FROM patient;
SELECT * FROM medical_record;

SELECT * 
FROM patient
WHERE patient_id IN
	(SELECT patient_id
	FROM medical_record
	WHERE diagnosis = 'Migraine'
	);

--Can't use Order By in SQ
SELECT * 
FROM patient
WHERE patient_id IN
	(SELECT patient_id
	FROM medical_record
	WHERE diagnosis = 'Migraine'
	ORDER BY patient_id
	);

SELECT * 
FROM patient
WHERE patient_id IN
	(SELECT patient_id
	FROM medical_record
	WHERE diagnosis = 'Migraine'
	)
	ORDER BY patient_id;

------------------------------------------------------------------------------------------------------------------------------

--Lec #24 
--Self Contained and Co-related Sub Queries
--Self Contained Sub Query
SELECT * 
FROM film
WHERE film_id IN
	(SELECT film_id
	FROM film
	WHERE rental_rate = 0.99 AND
		rental_duration = 6
	);

SELECT title, rental_rate, length
FROM film f1
WHERE rental_rate > (
    SELECT AVG(rental_rate)
    FROM film f2
    WHERE f2.length = f1.length
);

SELECT DISTINCT [length] FROM film;

SELECT * 
FROM film
WHERE rental_rate IN(
	SELECT MIN(rental_rate)
	FROM film
	); 

------------------------------------------------------------------------------------------------------------------------------

--Lec #25
SELECT *
FROM category;

SELECT * 
FROM film;

SELECT *
FROM film_category
WHERE category_id = (
	SELECT category_id 
	FROM category
	WHERE [name] = 'Action'
	);

SELECT *
FROM film
WHERE film_id IN(
	SELECT film_id 
	FROM film_category
	WHERE category_id = 1
	);


--ANY
SELECT * 
FROM film
WHERE replacement_cost < ANY (
	SELECT replacement_cost
	FROM film
	WHERE title = 'ACADEMY DINOSAUR' OR
		title = 'AIRPORT POLLOCK'
		);

--ALL
SELECT * 
FROM film
WHERE replacement_cost < ALL (
	SELECT replacement_cost
	FROM film
	WHERE title = 'ACADEMY DINOSAUR' OR
		title = 'AIRPORT POLLOCK'
		);

------------------------------------------------------------------------------------------------------------------------------

--Lec #26
--INNER JOINS

SELECT * 
FROM medical_record;

SELECT * 
FROM prescription;

SELECT * 
FROM medical_record as mr
INNER JOIN prescription as p
ON mr.record_id = p.record_id;

SELECT mr.record_id, mr.patient_id, mr.doctor_id,
	mr.diagnosis, mr.notes, p.medicine_name, p.dosage, p.frequency, mr.visit_date
FROM medical_record as mr
INNER JOIN prescription as p
ON mr.record_id = p.record_id;

------------------------------------------------------------------------------------------------------------------------------

--Lec #27
--Types of Join
--Left Join

SELECT *
FROM patient;

SELECT * 
FROM patient p
LEFT OUTER JOIN medical_record mr
	ON p.patient_id = mr.patient_id;

--RIGHT JOIN
SELECT * 
FROM medical_record mr
RIGHT OUTER JOIN patient p
	ON mr.patient_id = p.patient_id;


--FULL JOIN
SELECT * 
FROM medical_record mr
FULL OUTER JOIN patient p
	ON mr.patient_id = p.patient_id;

--SELF JOIN 
USE SampleDatabase;

CREATE TABLE employee (
	emp_id INT PRIMARY KEY,
	emp_name VARCHAR(50) NOT NULL,
	manger_id INT NOT NULL
	);

INSERT INTO employee VALUES
	(1, 'Ali', 4),(2,'Amir', 4),
	(3, 'Anas', 5),(4, 'Hamza', 6),
	(5, 'Asghar', 1), (6, 'Nasir', 1);

SELECT A.emp_name "Employee", B.emp_name "Manager" 
FROM employee A
INNER JOIN employee B
	 ON A.manger_id=B.emp_id;

------------------------------------------------------------------------------------------------------------------------------

--Lec #55
--String Functions in SQL
--ASCII
SELECT ASCII('A');
SELECT ASCII('a');

--CHAR
SELECT CHAR(65);

--With Loop
DECLARE @start INT
SET @start = 65
WHILE (@start <= 90)
BEGIN
	PRINT CHAR(@start)
	SET @start = @start +1
END

--LTRIM 
SELECT LTRIM('           Hello');

--RTRIM
SELECT RTRIM(LTRIM('     Hello     '));

--LOWER
SELECT LOWER('ADEEL');

--UPPER
SELECT UPPER('adeel');

--REVERSE
SELECT REVERSE('Speridian Technologies');

--LEN
SELECT LEN('I have to do my all work within time');

------------------------------------------------------------------------------------------------------------------------------

--Lec #58 - 59
--Functions in SQL
--Scalar Function
--Without Parameters
CREATE FUNCTION show_massage()
RETURNS VARCHAR(100)
AS
BEGIN
	RETURN  'Welcome to Function'
END

SELECT dbo.show_massage();
--With Parameter
CREATE FUNCTION factorial(@num INT)
RETURNS INT
AS
BEGIN
	DECLARE @num1 INT = 1
	WHILE(@num > 0)
	BEGIN
		SET @num1 = @num1 * @num;
		SET @num = @num -1;
	END
	RETURN @num1
END

SELECT dbo.factorial(5);
--With Multiple Parameters
CREATE FUNCTION addition(@num1 INT, @num2 INT)
RETURNS INT
AS
BEGIN
	RETURN (@num1 * @num2)
END

EXECUTE sp_rename 'dbo.addition', 'multiplication';

SELECT dbo.multiplication(5, 10);

--ALTERATION of Table
ALTER FUNCTION multiplication(@num1 INT, @num2 INT, @num3 INT)
RETURNS INT
AS
BEGIN
	RETURN (@num1 * @num2 * @num3)
END

SELECT dbo.multiplication(5, 5, 10);

DROP FUNCTION dbo.multiplication;

CREATE FUNCTION voting_eligibilty(@age INT)
RETURNS VARCHAR(50)
AS
BEGIN
	DECLARE @str VARCHAR(50);
	IF(@age >= 18)
	BEGIN
		SET @str = 'You are eligible to vote';
	END
	ELSE
	BEGIN
		SET @str = 'You are not eligible to vote';
	END
	RETURN @str;
END

SELECT dbo.voting_eligibilty(17);

CREATE FUNCTION get_date()
RETURNS DATETIME
AS
BEGIN
	RETURN GETDATE()
END

SELECT dbo.get_date();

------------------------------------------------------------------------------------------------------------------------------

--Lec #60
--INLINE TABLE VALUED FUNCTION
--Without Parameter
CREATE FUNCTION fn_get_customers()
RETURNS TABLE
AS
RETURN (SELECT * FROM customer);

SELECT * FROM dbo.fn_get_customers();

SELECT * FROM customer;

ALTER FUNCTION fn_get_customers()
RETURNS TABLE
AS
RETURN (SELECT * FROM customer1);

--With Parameter
CREATE FUNCTION fn_get_student_by_name(@name VARCHAR(50))
RETURNS TABLE 
AS
RETURN (SELECT * FROM customer1	WHERE [name] = @name);

SELECT * FROM fn_get_student_by_name('Raqib');

------------------------------------------------------------------------------------------------------------------------------

--Lec #61
--Multi Statement Tabled Value Function
USE hospital_db;

CREATE FUNCTION fn_patient_by_gender(@gender VARCHAR(6))
RETURNS @table TABLE (patient_id INT, patient_name VARCHAR(50), gender VARCHAR(6))
AS
BEGIN
	INSERT INTO @table
	SELECT  patient_id, CONCAT_WS(' ', first_name, last_name), gender
	FROM patient 
	WHERE gender = @gender;

	RETURN
END

SELECT * 
FROM dbo.fn_patient_by_gender('Female');
