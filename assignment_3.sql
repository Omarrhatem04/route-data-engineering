use [Northwind]
--task 1.1--
SELECT
    c.CustomerID,
    c.CompanyName
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
	--------------------------------------------------------------
--1.2--
SELECT City AS CityList
FROM Customers
UNION
SELECT City
FROM Employees;
--------------------------------------------------------------------
--1.3--
select e.firstname + ' ' + e.lastname as employeename,
    m.firstname + '  ' + m.lastname as managername
    from employees as e
    left join Employees as m
on e.reportsto=m.employeeid;
---------------------------------------------------------------------
--2.1--
SELECT
    ProductID,
    ProductName,
    UnitPrice
FROM Products
WHERE UnitPrice > (SELECT AVG(UnitPrice) FROM Products);
-------------------------------------------------------------------------
--2.2--
SELECT
    c.CustomerID,
    c.CompanyName,
    (
        SELECT MAX(o.OrderDate)
        FROM Orders AS o
        WHERE o.CustomerID = c.CustomerID
    ) AS LatestOrderDate
FROM Customers AS c;
---------------------------------------------------------------------------
--3.1--
WITH CategoryAverages AS
(
    SELECT
        CategoryID,
        AVG(UnitPrice) AS AvgCategoryPrice
    FROM Products
    GROUP BY CategoryID
)
SELECT
    p.ProductName,
    cat.CategoryName,
    p.UnitPrice,
    ca.AvgCategoryPrice
FROM Products AS p
INNER JOIN CategoryAverages AS ca
    ON p.CategoryID = ca.CategoryID
INNER JOIN Categories AS cat
    ON p.CategoryID = cat.CategoryID;
---------------------------------------------------------------------------------
--3.2--
WITH CategoryAverages AS
(
    SELECT
        CategoryID,
        AVG(UnitPrice) AS AvgCategoryPrice
    FROM Products
    GROUP BY CategoryID
)
SELECT
    p.ProductName,
    cat.CategoryName,
    p.UnitPrice,
    ca.AvgCategoryPrice,
    p.UnitPrice - ca.AvgCategoryPrice AS PriceDifference
FROM Products AS p
INNER JOIN CategoryAverages AS ca
    ON p.CategoryID = ca.CategoryID
INNER JOIN Categories AS cat
    ON p.CategoryID = cat.CategoryID
ORDER BY cat.CategoryName, PriceDifference DESC;
