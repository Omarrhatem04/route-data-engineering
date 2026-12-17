use [Northwind]

SELECT
    c.CustomerID,
    c.CompanyName
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
	--------------------------------------------------------------
SELECT City AS CityList
FROM Customers
UNION
SELECT City
FROM Employees;
--------------------------------------------------------------------
select e.firstname + ' ' + e.lastname as employeename,
    m.firstname + '  ' + m.lastname as managername
    from employees as e
    left join Employees as m
on e.reportsto=m.employeeid;
---------------------------------------------------------------------
SELECT
    ProductID,
    ProductName,
    UnitPrice
FROM Products
WHERE UnitPrice > (SELECT AVG(UnitPrice) FROM Products);
-------------------------------------------------------------------------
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