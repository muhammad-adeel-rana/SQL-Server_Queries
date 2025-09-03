--Indexes
--Lec #28
--INDEXES in SQL
USE  sakila;

SELECT * 
FROM film;

--Non Clustered Index
CREATE INDEX ix_film_replacement_cost
ON film(replacement_cost ASC);

EXECUTE sp_helpindex film;

SELECT * 
FROM film
WHERE replacement_cost > 15 AND replacement_cost < 25;

DROP INDEX film.ix_film_replacement_cost;

----------------------------------------------------------------------------------------------------------------------

--Lec #29
--Clustered Index
USE hospital_db;

--USE to sort data in physical table
CREATE CLUSTERED INDEX idx_mra_id_clustered
ON medical_record_audit(audit_id ASC);

SELECT * 
FROM medical_record_audit;

USE SampleDatabase;

DROP TABLE employee;
CREATE TABLE employee (
	emp_id INT ,
	emp_name VARCHAR(50) NOT NULL,
	manger_id INT NOT NULL
	);

INSERT INTO employee VALUES
	(3, 'Anas', 5),(4, 'Hamza', 6),
	(1, 'Ali', 4),(2,'Amir', 4),
	(5, 'Asghar', 1), (6, 'Nasir', 1);

CREATE CLUSTERED INDEX idx_emp_id_clustered
ON employee (emp_id ASC);

DROP INDEX employee.idx_emp_id_clustered;

CREATE CLUSTERED INDEX idx_emp_id_name_clustered
ON employee (emp_id ASC, emp_name ASC);

SELECT * 
FROM employee;

----------------------------------------------------------------------------------------------------------------------

--Lec #30
--Non Clustered Index
CREATE NONCLUSTERED INDEX idx_emp_id_name_nonclustered
ON employee (emp_id ASC, emp_name ASC);

EXECUTE sp_helpindex employee;

DROP INDEX employee.idx_emp_id_name_nonclustered;

CREATE INDEX idx_emp_id_name_nonclustered
ON employee (emp_id ASC, emp_name ASC);

----------------------------------------------------------------------------------------------------------------------

--Lec #31
--UNIQUE and NON UNIQUE INDEXES
CREATE UNIQUE CLUSTERED INDEX idx_emp_id_clustered
ON employee (emp_id ASC);

INSERT INTO employee VALUES
	(3, 'Anas', 5),(4, 'Hamza', 6),
	(1, 'Ali', 4),(2,'Amir', 4),
	(5, 'Asghar', 1), (6, 'Nasir', 1);

CREATE UNIQUE INDEX idx_emp_name_nonclustered
ON employee (emp_name ASC);

INSERT INTO employee VALUES
	(7, 'Anas', 5)

SELECT * FROM employee;

DELETE FROM employee
WHERE emp_id = 7;

EXECUTE sp_helpindex employee;

----------------------------------------------------------------------------------------------------------------------
