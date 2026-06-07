WITH CTE_Employee as
(SELECT FirstName, LastName, Gender, Salary
, COUNT(gender) OVER (PARTITION by Gender) as TotalGender
, AVG(Salary) OVER (PARTITION by Gender) as AVGSalary
FROM SQL..EmployeeDemographics emp
JOIN SQL..EmployeeSalary sal
ON emp.EmployeeID = sal.EmployeeID
WHERE Salary > '45000'
)
SELECT *
From CTE_Employee


-- Temp Table
CREATE TABLE #temp_Employee (
EmployeeID int,
JobTitle varchar(100),
Salary int
)
Select *
From #temp_Employee
INSERT INTO #temp_Employee VALUES (
'1001', 'HR', '45000' )


INSERT INTO #temp_Employee
SELECT *
FROM SQL..EmployeeSalary


DROP TABLE IF EXISTS #temp_Employee2
CREATE TABLE #Temp_Employee2 (
JobTitle varchar(50),
EmployeesPerJob int,
AvgAge int,
AvgSalary int)

INSERT INTO #Temp_Employee2
SELECT JobTitle, COUNT(JobTitle), Avg(Age), AVG(Salary)
FROM SQL..EmployeeDemographics emp
JOIN SQL..EmployeeSalary sal
ON emp.EmployeeID = sal.EmployeeID
Group by JobTitle

SELECT *
FROM #Temp_Employee2

SELECT *
FROM [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeSalary]

-- Subquery in Select

SELECT EmployeeID, Salary, (Select AVG(Salary) From [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeSalary]) as AllAvgSalary
FROM [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeSalary]

-- Partition By

SELECT EmployeeID, Salary, AVG(Salary) over () as AllAvgSalary
FROM [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeSalary]

-- Group By

SELECT EmployeeID, Salary, AVG(Salary) as AllAvgSalary
FROM [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeSalary]
Group By EmployeeID, Salary
Order By 1,2

-- Subquery in From

SELECT a.EmployeeID, AllAvgSalary 
From (Select EmployeeID, Salary, AVG(Salary) over () as AllAvgSalary
FROM [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeSalary]) a

-- Subquery in Where

SELECT EmployeeID, JobTitle, Salary
FROM [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeSalary]
Where EmployeeID in (
	Select EmployeeID
	From [SQL_WEEK14_ SangoladeEniola].[dbo].[EmployeeDemographics]
	Where Age > 30)