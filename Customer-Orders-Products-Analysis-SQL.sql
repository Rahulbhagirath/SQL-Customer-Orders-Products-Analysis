CREATE DATABASE Customers_Orders_Products
USE Customers_Orders_Products

CREATE TABLE Customers ( CustomerID INT PRIMARY KEY, 
Name VARCHAR(50), 
Email VARCHAR(100))
 
INSERT INTO Customers (CustomerID,Name,Email)
VALUES  
(1, 'John Doe', 'johndoe@example.com'),  
(2, 'Jane Smith', 'janesmith@example.com'),  
(3, 'Robert Johnson', 'robertjohnson@example.com'),  
(4, 'Emily Brown', 'emilybrown@example.com'),  
(5, 'Michael Davis', 'michaeldavis@example.com'),  
(6, 'Sarah Wilson', 'sarahwilson@example.com'),  
(7, 'David Thompson', 'davidthompson@example.com'),  
(8, 'Jessica Lee', 'jessicalee@example.com'),  
(9, 'William Turner', 'williamturner@example.com'),  
(10, 'Olivia Martinez', 'oliviamartinez@example.com'), 
(11, 'James Anderson', 'jamesanderson@example.com'), 
(12, 'Kelly Clarkson', 'kellyclarkson@example.com')

CREATE TABLE Orders (OrderID INT PRIMARY KEY, 
CustomerID INT, 
ProductName VARCHAR(50), 
OrderDate DATE, 
Quantity INT, 
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))

INSERT INTO Orders (OrderID, CustomerID, ProductName, OrderDate, Quantity) 
VALUES  
(1, 1, 'Product A', '2023-07-01', 5),  
(2, 2, 'Product B', '2023-07-02', 3),  
(3, 3, 'Product C', '2023-07-03', 2),  
(4, 4, 'Product A', '2023-07-04', 1),  
(5, 5, 'Product B', '2023-07-05', 4),  
(6, 6, 'Product C', '2023-07-06', 2),  
(7, 7, 'Product A', '2023-07-07', 3),  
(8, 8, 'Product B', '2023-07-08', 2),  
(9, 9, 'Product C', '2023-07-09', 5),  
(10, 10, 'Product A', '2023-07-10', 1), 
(11, 11, 'Product D', '2023-07-10', 3), 
(12, 12, 'Product E', '2023-07-11', 6), 
(13, 5, 'Product G', '2023-07-12', 2), 
(14, 4, 'Product H', '2023-07-13', 4), 
(15, 6, 'Product I', '2023-07-14', 3)

CREATE TABLE Products (ProductID INT PRIMARY KEY, 
ProductName VARCHAR(50), 
Price DECIMAL(10, 2))

INSERT INTO Products(ProductID,ProductName,Price)
VALUES  
(1, 'Product A', 10.99),  
(2, 'Product B', 8.99),  
(3, 'Product C', 5.99),  
(4, 'Product D', 12.99),  
(5, 'Product E', 7.99),  
(6, 'Product F', 6.99),  
(7, 'Product G', 9.99),  
(8, 'Product H', 11.99),  
(9, 'Product I', 14.99),  
(10, 'Product J', 4.99), 
(11, 'Product K', 3.99), 
(12, 'Product L', 15.99)

--Task 1

--1. Write a query to retrieve all records from the Customers table.. 

SELECT * FROM CUSTOMERS

--2. Write a query to retrieve the names and email addresses of customers 
--whose names start with 'J'. 

SELECT NAME,EMAIL FROM CUSTOMERS WHERE NAME LIKE 'J%'

--3. Write a query to retrieve the order details (OrderID, ProductName, 
--Quantity) for all orders.. 

SELECT OrderID, ProductName,Quantity FROM ORDERS

--4.Write a query to calculate the total quantity of products ordered. 


SELECT * FROM ORDERS

SELECT SUM(Quantity) as total_quantity from Orders

--5. Write a query to retrieve the names of customers who have placed an order. 

SELECT * FROM CUSTOMERS
SELECT * FROM ORDERS
SELECT * FROM PRODUCTS

SELECT C.CustomerID, C.Name FROM CUSTOMERS C 
INNER JOIN ORDERS O 
ON C.CUSTOMERID = O.CUSTOMERID 

--6. Write a query to retrieve the products with a price greater than $10.00. 

SELECT PRODUCTNAME,Price FROM PRODUCTS WHERE PRICE > 10.00

--7. Write a query to retrieve the customer name and order date for all orders 
---placed on or after '2023-07-05'.

SELECT C.CUSTOMERID,C.NAME,O.OrderID, O.OrderDate FROM CUSTOMERS C
INNER JOIN ORDERS O
ON C.CUSTOMERID = O.CustomerID
WHERE OrderDate >= '2023-07-05'

--8. Write a query to calculate the average price of all products. 

SELECT AVG(PRICE) AS AVG_PRICE FROM PRODUCTS 

--9. Write a query to retrieve the customer names along with the total quantity 
--of products they have ordered.

SELECT C.CUSTOMERID,C.NAME,SUM(O.QUANTITY) AS TOTAL_QUANTITY
FROM CUSTOMERS C
INNER JOIN ORDERS O
ON C.CUSTOMERID = O.CUSTOMERID
GROUP BY C.CUSTOMERID,C.NAME
   
--10. Write a query to retrieve the products that have not been ordered. 

SELECT P.PRODUCTNAME,O.Quantity
FROM PRODUCTS P
LEFT JOIN ORDERS O
ON P.PRODUCTNAME = O.PRODUCTNAME
WHERE O.Quantity IS NULL;

USE Customers_Orders_Products

SELECT * FROM CUSTOMERS
SELECT * FROM ORDERS
SELECT * FROM PRODUCTS

--Task - 2
--1. Write a query to retrieve the top 5 customers who have placed the 
--highest total quantity of orders. 

SELECT TOP 5 C.Name, SUM(O.Quantity) AS Qty FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.Name ORDER BY Qty DESC;

--2. Write a query to calculate the average price of products for each product category. 

ALTER TABLE PRODUCTS ADD CATEGORY VARCHAR(50)

UPDATE PRODUCTS
SET CATEGORY =
    CASE
        WHEN PRODUCTID BETWEEN 1 AND 4 THEN 'MOBILE'
        WHEN PRODUCTID BETWEEN 5 AND 9 THEN 'LAPTOP'
        WHEN PRODUCTID BETWEEN 10 AND 12 THEN 'MOUSE'
    END;

SELECT CATEGORY, AVG(PRICE) AS CATEGORY_AVG_PRICE FROM PRODUCTS GROUP BY CATEGORY

--3.Write a query to retrieve the customers who have not placed any orders. 


SELECT C.* FROM Customers C LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID WHERE O.OrderID IS NULL;


--4.Write a query to retrieve the order details (OrderID, ProductName, 
--Quantity) for orders placed by customers whose names start with 'M'. 

SELECT C.NAME,O.ORDERID,O.PRODUCTNAME,O.QUANTITY FROM CUSTOMERS C
INNER JOIN ORDERS O
ON C.CUSTOMERID = O.CUSTOMERID
WHERE C.NAME LIKE 'M%'

--5. Write a query to calculate the total revenue generated from all orders.

SELECT SUM(O.QUANTITY * P.PRICE) AS TOTAL_REVENUE
FROM ORDERS O
INNER JOIN PRODUCTS P
ON O.PRODUCTNAME = P.PRODUCTNAME


--6. Write a query to retrieve the customer names along with the total revenue generated from their orders. 

SELECT C.NAME, SUM(O.QUANTITY * P.PRICE) AS TOTAL_REVENUE
FROM ORDERS O
INNER JOIN PRODUCTS P
ON O.PRODUCTNAME = P.PRODUCTNAME
INNER JOIN CUSTOMERS C
ON O.CUSTOMERID = C.CUSTOMERID
GROUP BY C.Name

--7. Write a query to retrieve the customers who have placed at least one order for each product category. 

SELECT C.NAME, P.CATEGORY, O.Quantity 
FROM CUSTOMERS C
INNER JOIN ORDERS O
ON C.CUSTOMERID = O.CustomerID
INNER JOIN PRODUCTS P
ON O.PRODUCTNAME = P.PRODUCTNAME
WHERE O.QUANTITY >= 1

--8. Write a query to retrieve the customers who have placed orders on consecutive days. 

SELECT C.CUSTOMERID,C.NAME,O.QUANTITY,O.ORDERDATE,
    ROW_NUMBER() OVER(PARTITION BY C.NAME ORDER BY O.ORDERDATE ASC) AS ROW_NUM
FROM CUSTOMERS C
INNER JOIN ORDERS O
ON C.CUSTOMERID = O.CUSTOMERID

 --9. Write a query to retrieve the top 3 products with the highest average quantity ordered. 

SELECT * FROM CUSTOMERS
SELECT * FROM ORDERS
SELECT * FROM PRODUCTS

SELECT TOP 3 PRODUCTNAME, AVG(QUANTITY) AS AVG_ORDERS FROM Orders GROUP BY ProductName ORDER BY AVG_ORDERS desc


--10. Write a query to calculate the percentage of orders that have a quantity greater than the average quantity.


WITH AVG_QTY AS
(SELECT AVG(Quantity) AS Average_Quantity FROM Orders)
SELECT COUNT(CASE
        WHEN O.Quantity > A.Average_Quantity THEN 1
    END) * 100.0 / COUNT(*) AS Percentage
FROM ORDERS O
CROSS JOIN AVG_QTY A;