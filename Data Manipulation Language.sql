--Data Manipulation Language
--Lec #6-7
--Insertion in table with UNIQUE and NOT NULL constraints
INSERT INTO Employee VALUES (
	1, 'Ali', 'Accounts', '35000'
	);

--Violated Entry
INSERT INTO Employee VALUES (
	1, 'Haider', 'HR', '55000'
	);
	
INSERT INTO Employee VALUES (
	2, 'Haider', 'HR', '55000'
	);

--Insertion in table with PRIMARY KEY constraint
INSERT INTO voter_list VALUES(
	1, 'Ijaz', 22);

--Violated Entry
INSERT INTO voter_list (voter_name, voter_age) VALUES(
	'Ijaz', 22);

--Insertion in table with CHECK constraint
INSERT INTO voter_list VALUES(
	1, 'Ijaz', 22);
INSERT INTO voter_list VALUES(
	2, 'Hassan', 17);

--Insertion in table with DEFAULT constraint
INSERT INTO voter_list VALUES(
	1, 'Ijaz', 22);
INSERT INTO voter_list (voter_id, voter_name) VALUES(
	2, 'Hassan');

--Upddating entries
UPDATE new_voter_list SET voter_city = 'Hyderabad' WHERE voter_id = 2;

-- INSERTION with IDENTITY AUTO INCREMENT COMMAND
INSERT INTO teacher_tbl VALUES (
		'Amir', 'BSC', '200000'
		);

INSERT INTO teacher_tbl VALUES (
		'Ahmad', 'PHD', '2000000'
		),(
		'Ali', 'Matric', '20000'
		);

----------------------------------------------------------------------------------------------------------------------

--Lec #8
--Insertion with Primary/Foreign Key
INSERT INTO customer_tbl VALUES
	('Ali', 'Latifabad No: 8', 'Hyderabad'),
	('Anas', 'Latifabad No: 3', 'Hyderabad'),
	('Zain', 'Latifabad No: 6', 'Hyderabad'),
	('Amir', 'Latifabad No: 7', 'Hyderabad');

INSERT INTO [order] VALUES
	('HardDisk', 2, 500,3),
	('Ram',1,300,1),
	('Keybord',3,400,4),
	('Mouse', 2, 300,3);

--Violated Entry
INSERT INTO [order] VALUES
	('USB', 2, 1000,5);

DELETE FROM customer_tbl WHERE c_id = 3;

----------------------------------------------------------------------------------------------------------------------

--Lec #9
--Insertion into Composite Key Table
INSERT INTO employee VALUES
	(1,1,'Amir', 'Male', 23000, 'IT', 'ALI', 'Multan'),
	(2,2,'Sana', 'Female', 24000, 'HR', 'ALI', 'Multan'),
	(3,1,'Ahsan', 'Male', 22000, 'IT', 'ALI', 'Multan'),
	(4,2,'Humayion', 'Male', 25000, 'HR', 'ALI', 'Multan'),
	(5,1,'Ayesha', 'Female', 29000, 'IT', 'ALI', 'Multan');

--Violated Entry
INSERT INTO employee VALUES
	(1,1,'Sana', 'Female', 24000, 'HR', 'ALI', 'Multan');

----------------------------------------------------------------------------------------------------------------------

--Lec #53
--Table Backups
--All Data
SELECT *
INTO employee_backup
FROM employee;

SELECT * 
FROM employee_backup;

DROP TABLE employee_backup;
--Particular Column
SELECT emp_id, emp_name
INTO employee_backup
FROM employee;

DROP TABLE employee_backup;
--Specific Rows
SELECT emp_id, emp_name
INTO employee_backup
FROM employee
WHERE emp_id < 5;

--Backup of Multiple Tables together
SELECT c.*,
	o.OrderID,
	o.OrderDate,
	o.OrderTotal
INTO customer_order
FROM Customer c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT * 
FROM customer_order;

--Table Backup in another Database
SELECT *
INTO EMP.dbo.employee_backup
FROM employee;

--Backup only attributes
SELECT *
INTO employee_backup
FROM employee
WHERE 1<>1;

----------------------------------------------------------------------------------------------------------------------

--Lec #54
--Backup Table in Existing Table
SELECT * FROM hockey_player;
SELECT * FROM football_player;

INSERT INTO football_player
SELECT * 
FROM hockey_player;

INSERT INTO employee_backup (emp_id, emp_name)
SELECT emp_id, emp_name
FROM employee;

ALTER TABLE employee_backup
ALTER COLUMN manger_id INT;

----------------------------------------------------------------------------------------------------------------------

--Lec #56
--GUID Globally Unique Identifier
SELECT NEWID();
CREATE DATABASE temp_db;

USE temp_db;

CREATE TABLE customer_karachi(
	id INT PRIMARY KEY IDENTITY,
	[name] VARCHAR(50));

CREATE TABLE customer_hyderabad(
	id INT PRIMARY KEY IDENTITY,
	[name] VARCHAR(50));

INSERT INTO customer_hyderabad
VALUES('Anas'), ('Hammad'), ('Zeashan');

INSERT INTO customer_karachi
VALUES('Raqib'), ('Sultan'), ('Rehan');

DROP TABLE customer;
CREATE TABLE customer(
	id INT PRIMARY KEY,
	[name] VARCHAR(50));

INSERT INTO customer
SELECT * 
FROM customer_hyderabad
UNION ALL
SELECT * FROM customer_karachi;

--with Unique Identifier
CREATE TABLE customer_karachi1(
	id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT newid(),
	[name] VARCHAR(50));

CREATE TABLE customer_hyderabad1(
	id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT newid(),
	[name] VARCHAR(50));

INSERT INTO customer_hyderabad1
VALUES(DEFAULT, 'Anas'), (DEFAULT, 'Hammad'), (DEFAULT, 'Zeashan');

INSERT INTO customer_karachi1
VALUES(DEFAULT, 'Raqib'), (DEFAULT,'Sultan'), (DEFAULT, 'Rehan');

SELECT * 
FROM customer_hyderabad1;

SELECT *
FROM customer_karachi1;

CREATE TABLE customer1(
	id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
	[name] VARCHAR(50));

----------------------------------------------------------------------------------------------------------------------

--Lec #57
--Merge in SQL
 CREATE TABLE target_tbl(
	id INT,
	[name] VARCHAR(50),
	gender CHAR(6)
	CHECK (gender IN ('Male', 'Female'))
	);

CREATE TABLE source_tbl(
	id INT,
	[name] VARCHAR(50),
	gender CHAR(6)
	CHECK (gender IN ('Male', 'Female'))
	);

INSERT INTO source_tbl VALUES
	(1, 'Ali', 'Male'),
	(2, 'Afshan', 'Female'),
	(3, 'Usman', 'Male');

DROP TABLE source_tbl;
INSERT INTO target_tbl VALUES
	(1, 'Amir', 'Male'),
	(3, 'Usman', 'Male'),
	(4, 'Muntaha', 'Female'),
	(5, 'Momina', 'Female');

SELECT * 
FROM source_tbl;

SELECT * 
FROM target_tbl;


--UPDATE, INSERT and DELETE
MERGE target_tbl T
USING source_tbl S
ON T.id = S.id
WHEN MATCHED THEN
	UPDATE SET T.[name] = S.[name],
	T.gender=S.gender
WHEN NOT MATCHED BY TARGET THEN 
	INSERT (id, [name], gender)
	VALUES (S.id, S.[name], S.gender)
WHEN NOT MATCHED BY source THEN
DELETE;

--When Just UPDATE and INSERT
MERGE target_tbl T
USING source_tbl S
ON T.id = S.id
WHEN MATCHED THEN
	UPDATE SET T.[name] = S.[name],
	T.gender=S.gender
WHEN NOT MATCHED BY TARGET THEN 
	INSERT (id, [name], gender)
	VALUES (S.id, S.[name], S.gender);


