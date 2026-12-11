USE northwind;

-- 1- Add a new supplier.
INSERT INTO suppliers (CompanyName, ContactName, ContactTitle, Address, City, PostalCode, Country)
VALUES ('Eat OffBeat', 'Emad Alhanoun', 'CEO',
        '75 9th Ave', 'New York', '10011', 'USA');

-- 2- Add a new product provided by that supplier.
INSERT INTO products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice)
VALUES ('Chicken Shawarma', 30, 6, 1, 16.99 );

-- 3- List all products and their suppliers.
SELECT products.ProductName, suppliers.CompanyName
FROM products JOIN suppliers ON products.SupplierID = suppliers.SupplierID;

-- 4- Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = 1
WHERE ProductName = 'Chicken Shawarma';

-- 5- List the products and prices of all products from that supplier.
SELECT products.ProductName, products.UnitPrice, suppliers.CompanyName
FROM products JOIN suppliers ON products.SupplierID = suppliers.SupplierID
WHERE CompanyName = 'Eat OffBeat';

-- 6- Delete the new product.
DELETE FROM products WHERE ProductName = 'Chicken Shawarma';

-- 7- Delete the new supplier.
DELETE FROM suppliers WHERE CompanyName = 'Eat OffBeat';

-- 8- List all products.
SELECT * FROM products;

-- 9- List all suppliers.
SELECT * FROM suppliers;