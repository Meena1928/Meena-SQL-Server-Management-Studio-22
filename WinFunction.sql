create database WinFunction

create table WinFunction.dbo.Products
(
Prod_ID int , Prod_Name varchar(10), Prod_Type varchar(10)
)
Insert into WinFunction.dbo.Products (Prod_ID,Prod_Name,Prod_Type)
values
(1,'Motorola','Mobile'),
(2,'Hp','Laptop'),
(3,'Motorola','Mobile'),
(4,'Samsung','Laptop'),
(5,'Realme','Mobile')

Insert into WinFunction.dbo.Products (Prod_ID,Prod_Name,Prod_Type)
values
(6,'Samsung','Laptop'),
(7,'Realme','Mobile')


delete from Products
where
Prod_ID=6

--ROW_NUMBER:
--1.Identify duplicate records using ROW_NUMBER.
Select Prod_ID,Prod_Name,Prod_Type , 
ROW_NUMBER () OVER(
partition By Prod_Name
order by Prod_ID) as Result
from Products

--RANK:
create table SalaryRange(E_ID int , E_Name varchar(10), E_Salary decimal)

Insert into SalaryRange(E_ID,E_Name,E_Salary)
values 
(1,'Ram', 90000),
(2,'Murali', 60000),
(3,'Ria', 70000),
(4,'John', 60000),
(5,'Tom', 70000)

Select * from SalaryRange;

With SalaryRank as
(
  Select E_Name,
   RANK() OVER(Order by E_Salary desc) as SalDesc
   from SalaryRange
)
Select * FROM SalaryRank
Where SalDesc<4

--2.Find top 3 employees by salary in each department.

Create table SalDept(Em_Name varchar(10) , Em_Dept_ID int , Em_Salary decimal(10,2))

INSERT INTO SalDept(Em_Name,Em_Dept_ID,Em_Salary)
VALUES
('Priya', 101, 65000),
('Kumar', 101, 50000),
('Ravi', 103, 55000),
('Anu', 103, 45000),
('Joe', 106, 65000),
('Sam', 106, 60000);

Select * from SalDept;

With TempSal AS
(
Select *,
ROW_NUMBER() OVER(Partition by Em_Dept_ID  order by Em_Salary desc) as TopSal
from SalDept
)
Select * from TempSal
where TopSal<=3

--3. Calculate running totals.
Select *,
SUM(Em_Salary) over( ORDER BY Em_Name
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS Running_Total
FROM SalDept;

--4.Lag

create table MonthlySales(Sales_Month date , Sales_Amount decimal(10,2) )

insert into MonthlySales (Sales_Month , Sales_Amount)
VALUES
('2026-01-01', 50000),
('2026-02-01', 65000),
('2026-03-01', 55000),
('2026-04-01', 80000),
('2026-05-01', 75000)

Select Sales_Month , Sales_Amount,
    LAG(Sales_Amount) Over(ORDER BY Sales_Month) AS Previous_Month_Sales
from MonthlySales;





