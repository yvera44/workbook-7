USE Northwind;

-- 1
SELECT ProductID, 
	ProductName, 
    UnitPrice, 
    CategoryName
FROM Products
JOIN Categories
ON Products.CategoryID = Categories.CategoryID
ORDER BY CategoryName, 
	ProductName;

-- 2
SELECT ProductID,
	ProductName, 
	UnitPrice, 
    CompanyName AS SupplierName
FROM Products
JOIN Suppliers 
	ON Products.SupplierId, 
	Suppliers.SupplierID
WHERE UnitPrice > 75
ORDER BY ProductName;

-- 3
SELECT
	Products.ProductID,
	Products.ProductName,
	Products.UnitPrice,
	Categories.CategoryName,
	Suppliers.CompanyName
FROM Products
JOIN Categories
	ON Products.CategoryID = Categories.CategoryID
JOIN Suppliers
	ON Products.SupplierID = Suppliers.SupplierID
ORDER BY
	Products.ProductName; 

-- 4 
SELECT Products.ProductID,
	Products.ProductName,
	Categories.CategoryName
FROM Products
INNER JOIN Categories
	ON Products.CategoryID = Categories.CategoryID
WHERE Products.UnitPrice = (SELECT MAX(UnitPrice) FROM Products)
