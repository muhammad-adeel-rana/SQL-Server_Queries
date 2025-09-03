--Data Definition Language
--Lec #6-7
CREATE DATABASE EMP;
USE EMP;

--Creation with UNIQUE and NOT NULL
CREATE TABLE Employee (
	Empid INT UNIQUE NOT NULL,
	EmpName VARCHAR(50) NOT NULL,
	EmpDpt VARCHAR(50) NOT NULL,
	Salary VARCHAR(50) NOT NULL
	);

-- Creation with PRIMARY KEY
CREATE TABLE voter_list (
	voter_id INT PRIMARY KEY, 
	voter_name VARCHAR(50) NOT NULL,
	voter_age INT NOT NULL
	);

--Deletion of Table
TRUNCATE TABLE voter_list; --Delete Inside Data

DROP TABLE voter_list; --Delete whole Table

-- Creation with CHECK
CREATE TABLE voter_list (
	voter_id INT PRIMARY KEY, 
	voter_name VARCHAR(50) NOT NULL,
	voter_age INT NOT NULL
	CHECK(voter_age >= 18)
	);

-- Creation with DEFAULT
CREATE TABLE voter_list (
	voter_id INT PRIMARY KEY, 
	voter_name VARCHAR(50) NOT NULL,
	voter_age INT DEFAULT(18)
	);

-- ALTER Command
ALTER DATABASE EMP MODIFY NAME = employee;
EXECUTE sp_renamedb 'employee', 'EMP';

EXECUTE sp_rename 'voter_list', 'new_voter_list';
ALTER TABLE new_voter_list RENAME TO voter_list; -- Can't change name in SQL Server

ALTER TABLE new_voter_list add voter_city VARCHAR(50);

ALTER TABLE new_voter_list DROP COLUMN voter_city;

ALTER TABLE new_voter_list ALTER COLUMN voter_name NVARCHAR(50);

-- IDENTITY AUTO INCREMENT COMMAND
CREATE TABLE teacher_tbl (
	t_id INT PRIMARY KEY IDENTITY,
	t_name VARCHAR(50) NOT NULL, 
	t_QUALIFICATION VARCHAR(50) NOT NULL,
	t_salary VARCHAR(50) NOT NULL
	)

DROP TABLE teacher_tbl; 

--IDENTITY(SEED, INCREMENT)
CREATE TABLE teacher_tbl (
	t_id INT PRIMARY KEY IDENTITY(100,5), 
	t_name VARCHAR(50) NOT NULL, 
	t_QUALIFICATION VARCHAR(50) NOT NULL,
	t_salary VARCHAR(50) NOT NULL
	);

--Lec #8
CREATE DATABASE batach_1709D;
USE batach_1709D;
-- PRIMARY KEY and FOREIGN KEY
CREATE TABLE customer_tbl(
	c_id INT PRIMARY KEY IDENTITY,
	c_name VARCHAR(50),
	c_address VARCHAR(MAX),
	city VARCHAR(50)
	);

CREATE TABLE [order](
	ord_id INT PRIMARY KEY IDENTITY,
	item VARCHAR(50),
	quantity INT,
	price_of_1 INT,
	c_id INT FOREIGN KEY REFERENCES customer_tbl(c_id)
	)

--Dropping and Adding Foriegn Key by ALTER
ALTER TABLE [order] DROP CONSTRAINT [FK__order__c_id__4E88ABD4];

ALTER TABLE [order] ADD FOREIGN KEY (c_id) REFERENCES customer_tbl(c_id);

--Lec #9
--COMPOSITE KEY
CREATE TABLE employee(
	emp_id INT NOT NULL,
	dept_id INT NOT NULL,
	emp_name VARCHAR(50),
	emp_gender VARCHAR(50),
	emp_salary INT,
	dept_name VARCHAR(50),
	dept_head VARCHAR(50),
	dept_location VARCHAR(50),
	PRIMARY KEY(emp_id, dept_id)
	);

DROP TABLE employee;

CREATE TABLE employee(
	emp_id INT NOT NULL,
	dept_id INT NOT NULL,
	emp_name VARCHAR(50),
	emp_gender VARCHAR(50),
	emp_salary INT,
	dept_name VARCHAR(50),
	dept_head VARCHAR(50),
	dept_location VARCHAR(50)
	);

ALTER TABLE employee ADD PRIMARY KEY (emp_id, dept_id);

--Lec #10
-- CONSTRAINTS with ALTER COMMAND
CREATE TABLE voter_tbl(
	voter_id INT,
	voter_name VARCHAR(50),
	voter_age INT
	);

ALTER TABLE voter_tbl ALTER COLUMN voter_name VARCHAR(50) NOT NULL;

ALTER TABLE voter_tbl ALTER COLUMN voter_name VARCHAR(50) NULL;

ALTER TABLE voter_tbl ADD UNIQUE (voter_id);
DELETE FROM voter_tbl WHERE voter_name = 'Ali';

ALTER TABLE voter_tbl DROP CONSTRAINT [UQ__voter_tb__B7950312C2AFBE20];

ALTER TABLE voter_tbl ADD PRIMARY KEY (voter_id);
ALTER TABLE voter_tbl ALTER COLUMN voter_id INT NOT NULL;
ALTER TABLE voter_tbl ADD PRIMARY KEY (voter_id);
ALTER TABLE voter_tbl DROP CONSTRAINT [PK__voter_tb__B79503131B9C8F17];

CREATE TABLE voter_city (
	c_id INT,
	c_name VARCHAR(50),
	voter_id INT
);

ALTER TABLE voter_city ADD FOREIGN KEY (voter_id)
	REFERENCES voter_tbl(voter_id);

ALTER TABLE voter_city DROP CONSTRAINT [FK__voter_cit__voter__59FA5E80];

ALTER TABLE voter_tbl ADD CHECK(voter_age >= 18); 

ALTER TABLE voter_tbl DROP CONSTRAINT [CK__voter_tbl__voter__5AEE82B9];

ALTER TABLE voter_tbl ADD DEFAULT 18 FOR voter_age;

--LEC # 11-12 CASCADING REFERENTIAL INTEGRITY 
DROP TABLE [order];
DROP TABLE customer_tbl;
--use CASCADE
CREATE TABLE customer_tbl(
	c_id INT PRIMARY KEY,
	c_name VARCHAR(50),
	c_address VARCHAR(MAX),
	city VARCHAR(50)
	);

CREATE TABLE [order](
	ord_id INT PRIMARY KEY,
	item VARCHAR(50),
	quantity INT,
	price_of_1 INT,
	c_id INT FOREIGN KEY REFERENCES customer_tbl(c_id)
	ON DELETE CASCADE
	ON UPDATE CASCADE
	);

DROP TABLE [order];
DROP TABLE customer_tbl;
--use SET NULL
CREATE TABLE customer_tbl(
	c_id INT PRIMARY KEY,
	c_name VARCHAR(50),
	c_address VARCHAR(MAX),
	city VARCHAR(50)
	);

CREATE TABLE [order](
	ord_id INT PRIMARY KEY,
	item VARCHAR(50),
	quantity INT,
	price_of_1 INT,
	c_id INT FOREIGN KEY REFERENCES customer_tbl(c_id)
	ON DELETE SET NULL
	ON UPDATE SET NULL
	);

-- USING SET DEFAULT 
DROP TABLE [order];
DROP TABLE customer_tbl;

CREATE TABLE customer_tbl(
	c_id INT PRIMARY KEY,
	c_name VARCHAR(50),
	c_address VARCHAR(MAX),
	city VARCHAR(50)
	);

CREATE TABLE [order](
	ord_id INT PRIMARY KEY,
	item VARCHAR(50),
	quantity INT,
	price_of_1 INT,
	c_id INT
	);

ALTER TABLE [order]
ADD CONSTRAINT DF_order_c_id DEFAULT 0 FOR c_id;

ALTER TABLE [order]
ADD CONSTRAINT FK_order_customer FOREIGN KEY (c_id)
REFERENCES customer_tbl(c_id)
ON DELETE SET DEFAULT
ON UPDATE SET DEFAULT;

--Renaming Database and Tables
sp_renamedb KCC, SampleDatabase;
sp_rename Customers, Customer;
