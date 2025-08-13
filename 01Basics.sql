CREATE DATABASE 01college;  -- to creat database
create database 01xyz_company;

DROP DATABASE 01xyz_company;  -- to delet database

USE 01college;                --  to seleect database tha we are working  in it

CREATE TABLE student (         -- to creat table
	rollno INT,
    name VARCHAR(30),
    age INT
);

INSERT INTO student            --  to inseart value into student table
VALUES
(101,"adam",12),
(102,"bob",14);

SELECT * FROM student;         --  to see table