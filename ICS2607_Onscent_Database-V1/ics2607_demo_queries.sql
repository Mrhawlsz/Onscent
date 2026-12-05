-- ============================================================================
-- ICS2607 PRESENTATION DEMO QUERIES (Aligned with Revised PT3 ERD)
-- ============================================================================
USE onscent_db;

-- 1. BASIC CRUD
SELECT p.productID, p.name, c.category_name, p.size, p.price, p.qty
FROM Products p
JOIN Categories c ON p.categoryID = c.categoryID;

-- 2. REQUIRED VALIDATION WARNINGS (4a - 4f)
-- 4a. Incorrect Datatype (string into DECIMAL price)
INSERT INTO Products (categoryID, name, description, scent_type, image_URL, price, qty, size)
VALUES (1, 'Test Scent', 'Test', 'floral', 'images/Linaia.jpg', 'two hundred', 10, '50 ml');

-- 4b. Not Following Proper Format (phone_num violates +63 9XX XXX XXXX)
INSERT INTO Address (userID, shipping_address, province, city, zip_code, phone_num)
VALUES (1, '123 St', 'NCR', 'Manila', '1008', '12345');

-- 4c. Missing Foreign Key (productID 999 does not exist)
INSERT INTO OrderLine (orderID, productID, qty, unit_price) VALUES (1, 999, 1, 200.00);

-- 4d. Duplicate Record (email already exists)
INSERT INTO Users (first_name, last_name, email, password)
VALUES ('Admin', 'Copy', 'admin@onscent.ph', 'pass123');

-- 4e. Leaving Required Data Blank (NULL first_name)
INSERT INTO Users (first_name, last_name, email, password)
VALUES (NULL, 'Blank', 'blank@onscent.ph', 'pass123');

-- 4f. Updating / Deleting Non-Existent Record (0 rows affected)
UPDATE Orders SET status = 'Completed' WHERE orderID = 404;
DELETE FROM Products WHERE productID = 404;


-- HELPPLZPLPLZPLZ
-- incorrect datatype    
INSERT INTO Products (productID, categoryID, name, price, qty) 
VALUES (999, 1, 'Vanilla Mist', 'free', 10);


-- not proper format 
INSERT INTO Orders (orderID, userID, AddressID, total_amount, date, status) 
VALUES (999, 1, 1, 500.00, 'not-a-date', 'Pending');

-- missing foreign key referential integrity 
INSERT INTO Products (productID, categoryID, name, price, qty) 
VALUES (999, 9999, 'Ocean Breeze', 250.00, 5);

-- Adding a duplicate record 
INSERT INTO Users (userID, first_name, last_name, email, password) 
VALUES (1, 'Juan', 'Dela Cruz', 'juan@email.com', 'pass123');

-- leaving required data field blank 
INSERT INTO Users (userID, first_name, last_name, password) 
VALUES (999, 'Maria', 'Clara', 'pass123');

-- Deleating or updating a record that does not exist
UPDATE Products SET price = 300.00 WHERE productID = 99999;

DELETE FROM Categories WHERE categoryID = 99999;
