--Triggers
--Lec #20
SELECT table_name FROM INFORMATION_SCHEMA.TABLES;

SELECT * FROM doctor;

CREATE TRIGGER tr_insert_doctor
ON doctor
AFTER INSERT
AS
BEGIN
    PRINT 'Something happened to the student table';
END

INSERT INTO doctor VALUES(
    'Sadia', 'Jamal', 'Neurologist', '03324567319', 'sadia@hospital.com'
);

INSERT INTO doctor VALUES(
    'Qasim', 'Khatak', 'Neurologist', '03323327319', 'qasim@hospital.com'
);

--Triger With INSERTION
ALTER TRIGGER tr_insert_doctor
ON doctor
AFTER INSERT
AS
BEGIN
    SELECT * FROM inserted;
END

--Triger for Deletion
CREATE TRIGGER tr_delete_doctor
ON doctor
AFTER DELETE
AS
BEGIN
    SELECT * FROM deleted;
END

DELETE FROM doctor WHERE doctor_id = 6;

CREATE TABLE patient_audit(
    audit_id INT PRIMARY KEY IDENTITY,
    Audit_info VARCHAR(max)
);

CREATE TRIGGER tr_patient_audit
ON patient
AFTER INSERT
AS 
BEGIN
    DECLARE @id INT;
    SELECT @id = patient_id FROM inserted;

    INSERT INTO patient_audit VALUES(
        'Patient with id ' + CAST(@id AS VARCHAR(50)) + ' is added at ' + CAST(GETDATE() AS VARCHAR(50))
    );
END

SELECT * FROM patient;

INSERT INTO patient VALUES (
    'Ahad', 'Ali', 'male', '1999-09-11', '03001234516', 'Multan'
);

SELECT * FROM patient_audit;

ALTER TRIGGER tr_patient_audit_delete
ON patient
AFTER DELETE
AS 
BEGIN
    DECLARE @id INT;
    SELECT @id = patient_id FROM deleted;

    INSERT INTO patient_audit VALUES(
        'Patient with id ' + CAST(@id AS VARCHAR(50)) + ' is Deleted at ' + CAST(GETDATE() AS VARCHAR(50))
    );
END

DELETE FROM patient WHERE patient_id=15;

--Triggers For Updation
CREATE TRIGGER tr_update_doctor
ON doctor
AFTER UPDATE
AS
BEGIN
    SELECT * FROM inserted;
    SELECT * FROM deleted;
END

SELECT * FROM doctor;

UPDATE doctor SET first_name = 'Zara' WHERE doctor_id = 2;

-- Lec #21
--INSTEAD OF Triggers
--Insertion
CREATE TRIGGER tr_insteadof_insert_med_record
ON medical_record
INSTEAD OF INSERT
AS
BEGIN
	PRINT 'You are not allowed to insert in this Table, Medical Records'
END

INSERT INTO medical_record VALUES(
	15, 7, '2025-07-04', 'Fever', 'Blood test required'
	);

--Deletion
CREATE TRIGGER tr_insteadof_delete_med_record
ON medical_record
INSTEAD OF DELETE
AS
BEGIN
	PRINT 'You are not allowed to DELETE in this Table, Medical Records'
END

DELETE FROM medical_record 
	WHERE record_id = 5;

--Updation
CREATE TRIGGER tr_insteadof_update_med_record
ON medical_record
INSTEAD OF UPDATE
AS
BEGIN
	PRINT 'You are not allowed to UPDATE in this Table, Medical Records'
END

UPDATE medical_record 
	SET record_id = 7
	WHERE record_id = 5;

--Audit Table with INSTEAD OF Triggers
--Deletion
CREATE TABLE medical_record_audit (
	audit_id INT PRIMARY KEY IDENTITY,
    Audit_info VARCHAR(max)
	);

ALTER TRIGGER tr_insteadof_delete_med_record
ON medical_record
INSTEAD OF DELETE
AS
BEGIN
	PRINT 'You are not allowed to DELETE in this Table, Medical Records';
	INSERT INTO medical_record_audit VALUES(
		'Someone tries to delete data in Medical_record table at ' + CAST(GETDATE() AS VARCHAR(50))
		);
END

DELETE FROM medical_record 
	WHERE record_id = 5;

--Insertion
ALTER TRIGGER tr_insteadof_insert_med_record
ON medical_record
INSTEAD OF INSERT
AS
BEGIN
	PRINT 'You are not allowed to insert in this Table, Medical Records';
	INSERT INTO medical_record_audit VALUES(
		'Someone tries to insert data in Medical_record table at ' + CAST(GETDATE() AS VARCHAR(50))
		);
END

INSERT INTO medical_record VALUES(
	15, 7, '2025-07-04', 'Fever', 'Blood test required'
	);

--Updation
ALTER TRIGGER tr_insteadof_update_med_record
ON medical_record
INSTEAD OF UPDATE
AS
BEGIN
	PRINT 'You are not allowed to UPDATE in this Table, Medical Records';
	INSERT INTO medical_record_audit VALUES(
		'Someone tries to update data in Medical_record table at ' + CAST(GETDATE() AS VARCHAR(50))
		);
END

UPDATE medical_record 
	SET record_id = 7
	WHERE record_id = 5;

SELECT * FROM medical_record_audit;

EXECUTE SP_HELPTEXT tr_insteadof_update_med_record;

--WITH ENCRYPTION
ALTER TRIGGER tr_insteadof_update_med_record
ON medical_record
WITH ENCRYPTION
INSTEAD OF UPDATE
AS
BEGIN
	PRINT 'You are not allowed to UPDATE in this Table, Medical Records';
	INSERT INTO medical_record_audit VALUES(
		'Someone tries to update data in Medical_record table at ' + CAST(GETDATE() AS VARCHAR(50))
		);
END

 ------------------------------------------------------------------------------------------------------------------

--Lec #63 
--DDL Triggers
CREATE DATABASE trigger_db;
DROP DATABASE trigger_tbl;

USE trigger_db;

CREATE TRIGGER tr_ddl_table_create
ON DATABASE
FOR CREATE_TABLE
AS
BEGIN
	PRINT 'New Table Created !!';
END

CREATE TABLE test_tbl(id INT);

CREATE TRIGGER tr_ddl_table_alter
ON DATABASE
FOR ALTER_TABLE
AS
BEGIN
	PRINT 'A Table has been just altered';
END

ALTER TABLE test_tbl
ADD [name] VARCHAR(50);


CREATE TRIGGER tr_ddl_table_drop
ON DATABASE
FOR DROP_TABLE
AS
BEGIN
	PRINT 'You have jsut dropped a table';
END

DROP TABLE test_tbl;

DROP TRIGGER tr_ddl_table_create;

CREATE TRIGGER tr_ddl_table
ON DATABASE
FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE
AS
BEGIN
	PRINT 'You have jsut Created, Altered or Dropped a table !!';
END

--Lec #64
--DDL Triggers
--Triggers with Restriction
CREATE TRIGGER tr_table_create
ON DATABASE
FOR CREATE_TABLE
AS
BEGIN
	ROLLBACK
	PRINT 'You are not allowed to Create a new table';
END;

--Disabling Trigger
DISABLE TRIGGER tr_table_create ON DATABASE;

CREATE TABLE test_tbl(id INT);

--Enabling Trigger
ENABLE TRIGGER tr_table_create ON DATABASE;

CREATE TABLE test_tbl1(id INT);

--TRIGGER ON RENAME Statement
CREATE TRIGGER tr_rename
ON DATABASE
FOR RENAME
AS
BEGIN
	PRINT 'You have just renamed a table or table column!!';
END

EXECUTE SP_RENAME 'test_tbl', 'test_tbl1';

EXECUTE SP_RENAME 'test_tbl1.id', 'student_id';

--Dropping the Triggers
DROP TRIGGER tr_table_create ON DATABASE;


--Lec #65
--Server Scoped DDL Triggers
CREATE TRIGGER  tr_create_tbl
ON ALL SERVER
FOR CREATE_TABLE
AS
BEGIN
	PRINT 'A table jsut has been created';
END

CREATE TABLE test_tbl(id INT);

DROP TABLE test_tbl;

--Triggers with Restriction
ALTER TRIGGER  tr_create_tbl
ON ALL SERVER
FOR CREATE_TABLE
AS
BEGIN
	ROLLBACK
	PRINT 'You are not allowed to Create Table';
END

--For View
CREATE TRIGGER  tr_create_view
ON ALL SERVER
FOR CREATE_VIEW
AS
BEGIN
	ROLLBACK
	PRINT 'You are not allowed to Create VIEW';
END

DISABLE TRIGGER tr_create_tbl ON ALL SERVER;

CREATE VIEW vw_table
AS
SELECT * FROM test_tbl;

--ALTER TABLE with Encryption
ALTER TRIGGER  tr_create_view
ON ALL SERVER
WITH ENCRYPTION
FOR CREATE_VIEW
AS
BEGIN
	ROLLBACK
	PRINT 'You are not allowed to Create VIEW';
END

--DROP SERVER SCOPED DDL TRIGGER
DROP TRIGGER tr_create_view ON ALL SERVER;
