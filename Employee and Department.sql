--1. Create Employee and Department tables.

Create database ExampleEmpDept

create table ExampleEmpDept.dbo.Employee(emp_id int primary key , emp_name varchar(10), emp_department varchar(10) , emp_salary decimal(10,2))

Insert into ExampleEmpDept.dbo.Employee(emp_id,emp_name,emp_department,emp_salary)
values
(1,'Ramya','Manager',95000),
(2,'Soumya','Lead' , 75000.56),
(3,'Ram','QA',68000.98),
(4,'Murali','DEV',85000)

Alter table ExampleEmpDept.dbo.Employee
add dept_id int

update ExampleEmpDept.dbo.Employee
set dept_id=1
where emp_name='Ramya'

update ExampleEmpDept.dbo.Employee
set dept_id=2
where emp_name='Soumya'

update ExampleEmpDept.dbo.Employee
set dept_id=3
where emp_name='Ram'

update ExampleEmpDept.dbo.Employee
set dept_id=3
where emp_name='Murali'

Select*from ExampleEmpDept.dbo.Employee

create table ExampleEmpDept.dbo.Department(dept_id int primary key , dept_name varchar(10))

Insert into ExampleEmpDept.dbo.Department(dept_id , dept_name)
values
(1, 'HR'),
(2, 'Finance'),
(3, 'IT')

Select * from ExampleEmpDept.dbo.Department

--deptwise employee count and avg salary
select d.dept_name , count(e.emp_id) as Employee_Count ,
avg(e.emp_salary) as Avg_Salary
from Department d
Join Employee e
ON d.Dept_id = e.dept_id
GROUP BY D.Dept_Name;

--d.dept_name and count avg sal is required
--join  emp deptid and dept deptid as both are common

--JOINS 
--Inner join -- common in both tables
--Left join -- entire left table and common
--right join -- entire right and common
-- outer join --both tables

create table ExampleEmpDept.dbo.Student
(
student_ID int primary key ,
Student_Name varchar(10),
course_ID int 
)

Insert into Student(student_ID,Student_Name,course_ID)
values
(1,'Ram',101),
(2,'Ria',102),
(3,'Rini',103),
(4,'John',101),
(5,'Subi',102)

INSERT INTO Student
VALUES (6, 'Aarthi', 105);

Select*from Student

create table ExampleEmpDept.dbo.course
(
course_ID int primary key,
course_name varchar(10)
)
Insert into course(course_ID , course_name)
values
(101,'Java'),
(102,'Python'),
(103,'Playwright'),
(104,'.net')

Select*from course

--INNER JOIN
Select Student.Student_Name ,course.course_name
from Student
Inner join course
On Student.course_ID=course.course_ID

--Aarthi has a code 105 which does not exist , therefore aarthi didn't come in result

--LEFTJOIN
Select Student.Student_Name , course.course_name
from Student
Left join course
on Student.course_ID=course.course_ID
--Aarthi will be published due to left join 

--Right join
Select Student.Student_Name , course.course_name
from Student
Right join course
on Student.course_ID=course.course_ID

--outer join
Select Student.Student_Name , course.course_name
from Student
Full Outer join course
on Student.course_ID=course.course_ID

