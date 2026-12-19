--CRUD OPERATIONS--
--1.CREATE
--2.RETRIEVE
--3.UPDATE
--4.DELETE

--creating a database--
create database Employees

--creating a table for the Employees database
Use Employees
Go
create table EmployeeDetails
(
Emp_ID int , Emp_name varchar(10) , Emp_sal Decimal(10,2) , Emp_Location varchar(10)
);

--Inserting the values
Insert into EmployeeDetails(Emp_ID , Emp_name , Emp_sal ,Emp_Location)
values
(101 , 'Ram' , 45000 , 'Chennai'),
(102 , 'Murali' , 75000.34 , 'Trichy'),
(103 , 'Ria' , 85000 , 'Bangalore'),
(104 , 'Krish' , 55000.14 , 'Hyderabad')

Select * from EmployeeDetails

--Retrieve
Select Emp_name , Emp_location from EmployeeDetails 
where Emp_ID=101

Select * from EmployeeDetails 
where
Emp_name='Murali'

--Update
Update EmployeeDetails 
Set Emp_sal=90000
where Emp_ID=102

--Delete
Delete from EmployeeDetails
where Emp_location='Hyderabad'

--KEYS
--Primary key
Create table Employees.dbo.EmployeeInfo(Emp_ID int primary key , Emp_Name varchar(10) , Gender char(2))

Insert into EmployeeInfo(Emp_ID , Emp_Name , Gender)
VALUES
(1 , 'Ram' , 'M'),
(2 , 'Priya' , 'F'),
(3 , 'Ashok' , 'M'),
(4 , 'Rini' , 'F')

--Primary key does not accept duplicates , therefore throws error
Update EmployeeInfo
Set Emp_ID=1
Where Emp_Name='Rini'

--Foreign key
Create table Employees.dbo.Department(Dept_code int primary key , Dept_name varchar(10))

Insert into Department(Dept_code , Dept_name )
values
(1, 'Data'),
(2 , 'Dev'),
(3, 'QA'),
(4 , 'HR')

Select * from Department

--Another table 
create table Employees.dbo.EmployeeDpt 
(
Emp_ID int primary key , 
Emp_name varchar(10) , 
Dept_code int ,
Foreign key(Dept_code) references Department(Dept_code)
)

Insert into EmployeeDpt(Emp_ID,Emp_name,Dept_code)
values
(101, 'Rahul', 1),
(102, 'Priya', 2),
(103, 'Arun', 1),
(104, 'Divya', 3);

Select * from EmployeeDpt
-----
--NOT NULL CONSTRAINT
Create table Employees.dbo.rides(driver_id int primary key , ride_id int , pickup varchar(10) NOT NULL , dropLoc varchar(10) NOT NULL)

--Insert
Insert into rides(driver_id , ride_id , pickup , dropLoc)
values
(4, 101, 'Chennai' ,'Trichy'),
(3, 103, NULL ,'Coimbatore')

Select * from rides

--UNIQUE
Alter table Employees.dbo.rides
ADD CONSTRAINT UQ_Ride_Id UNIQUE (ride_id);

Insert into rides(driver_id , ride_id , pickup , dropLoc)
values
(5, 109, 'Chennai' ,'Trichy'),
(6, 107, 'Madurai' ,'Coimbatore')