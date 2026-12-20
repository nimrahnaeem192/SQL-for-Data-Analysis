DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(100)
);

INSERT INTO Customers (CustomerID, Name, Email)
VALUES (1, 'Nimra', 'nimra26@gmail.com'),
       (2, 'Sara', 'sara90@gmail.com'),
       (3, 'Ayesha', 'ayesha27@gmail.com');

SELECT* FROM Customers;

SELECT Email FROM Customers

SELECT* FROM Customers
WHERE Name = 'Sara';


SELECT Name FROM Customers
ORDER BY Name ASC; 

SELECT Name FROM Customers
ORDER BY CustomerID DESC;

SELECT DISTINCT Name
FROM Customers;



-- ________________________ Order Table _______________________________
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO Orders (OrderID, CustomerID, Amount)
VALUES
    (1, 1, 500.00),  
    (2, 2, 1200.00), 
    (3, 1, 800.00),  
    (4, 3, 600.00),  
    (5, 2, 400.00),   
    (6, 4, 1500.00);  

SELECT * FROM Orders;

SELECT SUM(Amount) AS TOTALSALES
FROM Orders;

SELECT COUNT(OrderID) AS TOTALORDERS
FROM Orders

SELECT AVG(Amount) AS AVERAGESALE
FROM Orders

SELECT CustomerID, SUM(Amount) AS TOTALSPENT
FROM Orders
GROUP BY CustomerID
HAVING SUM(Amount) > 1000;



-- ____________________ Day 4,5 _______________________________

SELECT Customers.NAME , Orders.Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


SELECT Customers.NAME , Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


SELECT Customers.NAME , Orders.Amount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


SELECT Customers.NAME , Orders.Amount
FROM Customers
FULL OUTER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


-- __________________ day 6 ________________________________________

SELECT Name
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE Amount > (SELECT AVG(Amount) FROM Orders)
);

SELECT 
    Name,
    (SELECT SUM(Amount) 
     FROM Orders 
     WHERE Orders.CustomerID = Customers.CustomerID) AS TotalSpent
FROM Customers;


SELECT Name, TotalSpent
FROM (
    SELECT CustomerID, SUM(Amount) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
) AS OrderSummary
JOIN Customers ON Customers.CustomerID = OrderSummary.CustomerID;





-- ______________________ Day 7 ___________________________________________

CREATE TABLE TechClub(
StudentID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(100)
);

INSERT INTO TechClub(StudentID, Name, Email)
VALUES (1, 'Zara', 'zara.techclub@gmail.com'),
       (2, 'Bilal', 'bilal.coder@gmail.com'),
       (3, 'Kiran', 'kiran.aihub@gmail.com'),
       (4, 'Ali', 'ali.devworld@gmail.com'),
       (5, 'Hassan', 'hassan.robotics@gmail.com');

SELECT * FROM TechClub;

CREATE TABLE SportsClub(
StudentID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(100)
);

INSERT INTO SportsClub(StudentID, Name, Email)
VALUES
    (1, 'Adeel', 'adeel.sports@gmail.com'),
    (2, 'Kiran', 'kiran.aihub@gmail.com'),
    (3, 'Mona', 'mona.striker@gmail.com'),
    (4, 'Bilal', 'bilal.coder@gmail.com'),
    (5, 'Rida', 'rida.runner@gmail.com');

SELECT * FROM SportsClub;

DROP TABLE IF EXISTS TechClub;
DROP TABLE IF EXISTS SportsClub;

CREATE TABLE TechClub(
StudentID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(100)
);

INSERT INTO TechClub(StudentID, Name, Email)
VALUES (1, 'Zara', 'zara.techclub@gmail.com'),
       (2, 'Bilal', 'bilal.coder@gmail.com'),
       (3, 'Kiran', 'kiran.aihub@gmail.com'),
       (4, 'Ali', 'ali.devworld@gmail.com'),
       (5, 'Hassan', 'hassan.robotics@gmail.com');

SELECT * FROM TechClub;

CREATE TABLE SportsClub(
StudentID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(100)
);

INSERT INTO SportsClub(StudentID, Name, Email)
VALUES
    (1, 'Adeel', 'adeel.sports@gmail.com'),
    (2, 'Kiran', 'kiran.aihub@gmail.com'),
    (3, 'Mona', 'mona.striker@gmail.com'),
    (4, 'Bilal', 'bilal.coder@gmail.com'),
    (5, 'Rida', 'rida.runner@gmail.com');

SELECT * FROM SportsClub;


SELECT Name, Email FROM TechClub
UNION
SELECT Name, Email FROM SportsClub

SELECT Name, Email FROM TechClub
UNION ALL
SELECT Name, Email FROM SportsClub

SELECT Name, Email FROM TechClub

SELECT Name, Email FROM SportsClub



-- _______________________ Day 8 _______________________________________

CREATE TABLE EmployeeData (
    EmployeeID INT PRIMARY KEY,
    FirstName CHAR(50),
	LastName VARCHAR(50),
	Email VARCHAR(100),
	JoiningDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO EmployeeData(EmployeeID, FirstName, LastName, Email, JoiningDate, Salary)
VALUES
    (1, 'Nimra', 'Shah', 'nimra.shah@company.com', '2022-03-15', 85000.00),
    (2, 'Bilal', 'Khan', 'bilal.khan@company.com', '2023-07-20', 72000.00),
    (3, 'Ayesha', 'Iqbal', 'ayesha.iqbal@company.com', '2021-11-02', 95000.00),
    (4, 'Zara', 'Rashid', 'zara.rashid@company.com', '2020-06-10', 110000.00),
    (5, 'Hassan', 'Ali', 'hassan.ali@company.com', '2024-01-12', 68000.00),
    (6, 'Sami', 'Ahmed', 'sami.ahmed@company.com', '2019-09-05', 125000.00);

SELECT * FROM EmployeeData;

-- STRING FUNCTIONS:
SELECT UPPER(CONCAT(TRIM(FirstName),' ',TRIM(LastName))) AS FullName ,LOWER(Email) AS EmployeeEmail,
       LEN(UPPER(CONCAT(TRIM(FirstName),' ',TRIM(LastName)))) AS FullName
FROM EmployeeData;

SELECT Email, SUBSTRING(Email, 0,5) AS Name
FROM EmployeeData;

SELECT REPLACE(LastName, 'Khan', 'Abbas') AS Updated
FROM EmployeeData;



--DATE FUNCTIONS
SELECT GETDATE() AS TODAY;

SELECT JoiningDate, 
   YEAR(JoiningDate) AS JoiningYear, 
   MONTH(JoiningDate) AS JoingMonth,
   DAY(JoiningDate) AS JoiningDay
FROM EmployeeData;

SELECT DATEADD(DAY, 7, GETDATE()) AS NextWeek
SELECT DATEDIFF(DAY, '2024-01-12', GETDATE()) AS LastWeek
SELECT FORMAT(GETDATE(), 'dd-MMM-yyyy') as FormattedDate



-- _______________________ DAY 9 _____________________________________

CREATE TABLE StoreSales (
   ProductID INT,
   ProductName VARCHAR(50),
   QuantitySold INT,
   TotalAmount DECIMAL(10,2)
);

INSERT INTO StoreSales (ProductID, ProductName, QuantitySold, TotalAmount)
VALUES
(1, 'Soap', 120, 2400.00),
(2, 'Shampoo', 85, 5100.50),
(3, 'Toothpaste', 60, NULL),
(4, 'Body Lotion', 40, 7200.75),
(5, 'Face Wash', 0, NULL);

SELECT * FROM StoreSales;

SELECT 
   ProductName,
   COALESCE(TotalAmount, 0) AS TotalAmount,
   CASE
     WHEN COALESCE(TotalAmount, 0) = 0 THEN 'No Sale'
	 WHEN QuantitySold < 2500 THEN 'Medium Sale'
	 ELSE 'High Sale'
 END AS ItemsSalesType
FROM StoreSales;



-- _____________________ Day 10 ___________________________________



SELECT * FROM (
SELECT 
ProductName,
TotalAmount,
ROW_NUMBER() OVER (ORDER BY TotalAmount DESC ) AS RowNum
FROM StoreSales 
) AS Ranked
WHERE RowNum <=5;


