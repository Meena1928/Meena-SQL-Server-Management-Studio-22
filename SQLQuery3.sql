create database aggfunctions 

create table aggfunctions.dbo.customerOrders
(
id int primary key , cust_name varchar(10),item_purchased varchar(10) , price decimal(10,2)
)

--Inserting values:
Insert into customerOrders(id,cust_name,item_purchased,price)
values
(1,'John','laptop',65789.99),
(2,'Sandra','Mobile',32999.89),
(3,'Ram','Headphones',3000.00),
(4,'Krish','Charger',2508.98)

select* from customerOrders

----count()
select count(*) as Result from customerOrders where price>0
select count(*) as Result from customerOrders where price>30000
select count(*) as Result from customerOrders where price>30000 and item_purchased='Laptop'
select count(*) as Result from customerOrders where price>30000 or item_purchased='Headphones'
select count(*) as Result from customerOrders where item_purchased in ('Headphones' , 'Laptop')
select count(*) as Result from customerOrders where item_purchased Not in ('Laptop')

----SUM()
select SUM(price) as Total_Value from customerOrders
select SUM(price) as Total_Value from customerOrders where price<4000
select SUM(price) as Total_Value from customerOrders where item_purchased in ('Mobile','charger')

---MIN()
select MIN(price) as Total_Value from customerOrders

--MAX()
select MAX(price) as Total_Value from customerOrders

--AVG()
select AVG(price) as Total_Value from customerOrders

--Alter table
Alter table customerOrders
add delivery_location varchar(10)

ALTER TABLE customerOrders
DROP COLUMN del_location

update customerOrders
set delivery_location='Chennai'
where id=1

update customerOrders
set delivery_location='Trichy'
where id=2

update customerOrders
set delivery_location='Madurai'
where id=3

update customerOrders
set delivery_location='Chennai'
where id=4

--GROUPBY
select delivery_location ,
SUM(price) as Total_Value from customerOrders
group by delivery_location

--Having
select delivery_location ,
SUM(price) as Total_Value from customerOrders
group by delivery_location 
having sum(price)>30000 --result should match the condition above 30k