#part3
#no1

CREATE DATABASE store
CREATE TABLE  products (ProductID INT(11) UNIQUE auto INCREMENT PRIMARY KEY,Product_name TEXT,Price DECIMAL (10,2),Stock INT(11),supplierID INT(11),FOREIGN KEY (supplierID) REFERENCES suppliers(supplierID))
CREATE TABLE suppliers (supplierID INT(11) UNIQUE auto INCREMENT PRIMARY KEY, supplier_name TEXT, contact_info TEXT)
CREATE TABLE sales (salesiD INT(11) UNIQUE auto INCREMENT PRIMARY KEY, ProductID INT(11), quantity_sold INT(11), sale_date DATE, FOREIGN KEY (ProductID) REFERENCES products(ProductID))

#no2
ALTER TABLE products ADD COLUMN category VARCHAR(255)
#no3
ALTER TABLE products DELETE COLUMN category
#no4
ALTER TABLE suppliers MODIFY COLUMN contact_info VARCHAR(15);
#no5
ALTER TABLE products MODIFY COLUMN Product_name NOT NULL;
#no6
INSERT INTO suppliers (supplier_name, contact_info) VALUES ('FreshFoods', '01001234567');
INSERT INTO products (Product_name, Price, Stock, supplierID) VALUES ('Milk', 15.00, 50, 1);
INSERT INTO products (Product_name, Price, Stock, supplierID) VALUES ('bread', 10.00, 30, 1);
INSERT INTO products (Product_name, Price, Stock, supplierID) VALUES ('egg',20, 40, 1);
INSERT INTO sales (ProductID, quantity_sold, sale_date) VALUES (1, 2, '2025-05-20');
#no7
UPDATE TABLE products SET Price = 25.00 WHERE Product_name = 'bread';
#no8
DELETE FROM products WHERE Product_name = 'egg';
#no9
SELECT Stock FROM products
#no10 
SELECT MAX(Stock) FROM products
#no11
SELECT * FROM suppliers LIKE 'F%'
#no12
SELECT Product_name FROM products LEFT JOIN sales (ProductID is NULL)
#no13
SELECT * from sales
#no14
GRANT SELECT, INSERT, and UPDATE ON products , salse, suppliers TO'store_manager'@'localhost'
#no15
REVOKE UPDATE ON products FROM 'store_manager'@'localhost'
#no16
GRANT DELETE ON sales'store_manager'@'localhost'