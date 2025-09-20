-- Use the provided database
USE salesdb;

-- ======================================================
-- Question 1: Achieving 1NF (First Normal Form)
-- ======================================================
-- Original table ProductDetail had multiple products in a single cell.
-- 1NF requires atomic values (one value per cell).
-- We split the products into separate rows.

DROP TABLE IF EXISTS ProductDetail_1NF;

CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(101, 'Chinedu Okafor', 'Infinix Phone'),
(101, 'Chinedu Okafor', 'Computer Mouse'),
(102, 'Amaka Adeyemi', 'Tecno Tablet'),
(102, 'Amaka Adeyemi', 'Wireless Keyboard'),
(102, 'Amaka Adeyemi', 'USB Flash Drive'),
(103, 'Kunle Balogun', 'Power Bank');

-- Preview the 1NF table
SELECT * FROM ProductDetail_1NF;

-- ======================================================
-- Question 2: Achieving 2NF (Second Normal Form)
-- ======================================================
-- In the 1NF OrderDetails table, CustomerName depended only on OrderID.
-- 2NF requires that every non-key attribute depends on the WHOLE primary key.
-- So we separate into Orders and OrderItems tables.

DROP TABLE IF EXISTS OrderItems;
DROP TABLE IF EXISTS Orders;

-- Orders table (removes partial dependency by storing CustomerName separately)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert unique orders
INSERT INTO Orders (OrderID, CustomerName)
VALUES
(101, 'Chinedu Okafor'),
(102, 'Amaka Adeyemi'),
(103, 'Kunle Balogun');

-- OrderItems table (each product belongs to an order)
CREATE TABLE OrderItems (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert items per order
INSERT INTO OrderItems (OrderID, Product, Quantity)
VALUES
(101, 'Infinix Phone', 2),
(101, 'Computer Mouse', 1),
(102, 'Tecno Tablet', 3),
(102, 'Wireless Keyboard', 1),
(102, 'USB Flash Drive', 2),
(103, 'Power Bank', 1);

-- Preview the 2NF tables
SELECT * FROM Orders;
SELECT * FROM OrderItems;
