-- 1. What is the product name(s) of the most expensive products?
SELECT ProductName
FROM products
WHERE UnitPrice =(SELECT MAX(UnitPrice)
                  FROM products);

-- 2. What is the order id, shipping name and shipping address of all orders shipped via "Federal Shipping"?
SELECT OrderID, ShipName, ShipAddress
FROM orders
WHERE ShipVia = (SELECT ShipperID
                 FROM shippers
                 WHERE CompanyName = 'Federal Shipping');

-- 3. What are the order ids of the orders that ordered "Sasquatch Ale"?
SELECT OrderID
FROM orders
WHERE OrderID IN (SELECT OrderID
       FROM `order details`
       WHERE ProductID = 34
       );

-- SELECT ProductID
--  FROM products
--  WHERE ProductName = 'Sasquatch Ale';


-- 4. What is the name of the employee that sold order 10266?
SELECT FirstName, LastName
FROM employees
WHERE EmployeeID IN (SELECT EmployeeID
                            FROM orders
                            WHERE OrderID = 10266);

-- 5. What is the name of the customer that bought order 10266?
SELECT CompanyName
FROM customers
WHERE CustomerID IN (SELECT CustomerID
                     FROM orders
                     WHERE OrderID = 10266);