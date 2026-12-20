create database schTypes

--star schema : one Fact Table is connected directly to multiple Dimension Tables.

create table Dim_Customer
(
    Customer_ID int primary key,
    Customer_Name varchar(100),
    City varchar(50)
)

create table Dim_Product
(
    Product_ID int primary key,
    Product_Name varchar(100),
    Category varchar(50)
)

create table Fact_Sales
(
    Sales_ID int primary key,
    Customer_ID int,
    Product_ID int,
    Quantity int,
    Sales_Amount decimal(10,2),

    foreign key (Customer_ID)
    references Dim_Customer(Customer_ID),

    foreign key (Product_ID)
    references Dim_Product(Product_ID)
)

--inserting values

insert into Dim_Customer
values
(101, 'Meena', 'Chennai'),
(102, 'Ram', 'Mumbai')

insert into Dim_Product
values
(501, 'Laptop', 'Electronics'),
(502, 'Mobile', 'Electronics')

insert into Fact_Sales
values
(1, 101, 501, 2, 100000),
(2, 102, 502, 1, 20000)

Select
    C.Customer_Name,
    C.City,
    P.Product_Name,
    F.Quantity,
    F.Sales_Amount
FROM Fact_Sales F
JOIN Dim_Customer C
    ON F.Customer_ID = C.Customer_ID
JOIN Dim_Product P
    ON F.Product_ID = P.Product_ID;


