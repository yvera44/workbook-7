-- 1
SELECT Count(SupplierID)
FROM suppliers;

-- 2
SELECT SUM(Salary)
FROM Employees;

-- 3 
SELECT MIN(UnitPrice)
From Products;

-- 4 
SELECT MAX(UnitPrice)
From Products;

-- 5
SELECT AVG(UnitPrice)
From Products;

-- 6 
SELECT SupplierID, COUNT(*) AS ProductName
FROM Products
GROUP BY SupplierID;

-- 7 
SELECT CategoryID, AVG(UnitPrice) 
FROM Products 
GROUP BY CategoryID;

-- 8 
SELECT SupplierId, COUNT(ProductName)
FROM Northind.Products
GROUP BY SupplierID
Having count(ProductName)>=5;

-- 9 
SELECT ProductID, ProductName, UnitPrice*UnitsInStock as inventory_value
FROM Products
ORDER BY inventory_value DESC, ProductName; 

-- 10
