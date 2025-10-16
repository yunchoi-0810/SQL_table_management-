
USE s4153036_s4172226;

-- --------------------------------------------------------
-- Clear Tables (safe with foreign keys)
-- --------------------------------------------------------
DELETE FROM Wishlist;
DELETE FROM OrderDetails;
DELETE FROM Orders;
DELETE FROM Reviews;
DELETE FROM Products;
DELETE FROM Suppliers;
DELETE FROM Customers;
DELETE FROM Categories;

-- Reset AUTO_INCREMENT values
ALTER TABLE Categories AUTO_INCREMENT = 1;
ALTER TABLE Suppliers AUTO_INCREMENT = 1;
ALTER TABLE Products AUTO_INCREMENT = 1;
ALTER TABLE Customers AUTO_INCREMENT = 1;
ALTER TABLE Orders AUTO_INCREMENT = 1;
ALTER TABLE OrderDetails AUTO_INCREMENT = 1;
ALTER TABLE Reviews AUTO_INCREMENT = 1;
ALTER TABLE Wishlist AUTO_INCREMENT = 1;

-- --------------------------------------------------------
-- Insert Categories
-- --------------------------------------------------------
INSERT INTO `Categories` (`CategoryID`, `CategoryName`, `ParentCategoryID`) VALUES
(1, 'Computers', NULL),
(2, 'Peripherals', NULL),
(3, 'Audio', NULL),
(4, 'Wearables', NULL),
(5, 'Storage', NULL);

-- --------------------------------------------------------
-- Insert Suppliers
-- --------------------------------------------------------
INSERT INTO `Suppliers` (`SupplierID`, `SupplierName`, `ContactInfo`, `PaymentTerms`) VALUES
(1, 'Global Tech Pty Ltd', 'info@globaltech.com', 'Net 30'),
(2, 'PeriPro Supplies', 'sales@peripro.com', 'Net 15'),
(3, 'SoundWave Dist.', 'contact@soundwave.io', 'Prepaid');

-- --------------------------------------------------------
-- Insert Products
-- --------------------------------------------------------
INSERT INTO `Products` (`ProductID`, `ProductName`, `Description`, `Price`, `StockLevel`, `ExpiryDate`, `ImageURL`, `Ingredients`, `CategoryID`, `SupplierID`) VALUES
(1, 'Laptop Pro 15', 'High performance laptop', 1599.99, 10, NULL, '/img/laptop15.jpg', NULL, 1, 1),
(2, 'Gaming Mouse', 'RGB gaming mouse', 79.99, 50, NULL, '/img/mouse.jpg', NULL, 2, 2),
(3, 'Wireless Headset', 'Noise cancelling over-ear headset', 199.99, 20, NULL, '/img/headset.jpg', NULL, 3, 3),
(4, 'Smart Watch', 'GPS waterproof smartwatch', 299.99, 15, NULL, '/img/watch.jpg', NULL, 4, 3),
(5, 'Portable SSD 1TB', 'External 1TB solid state drive', 129.99, 30, NULL, '/img/ssd1tb.jpg', NULL, 5, 2);

-- --------------------------------------------------------
-- Insert Customers
-- --------------------------------------------------------
INSERT INTO `Customers` (`CustomerID`, `FirstName`, `LastName`, `Email`, `PasswordHash`, `MembershipStatus`, `ContactDetails`, `CreatedAt`, `DOB`) VALUES
(1, 'Yun', 'Choi', 'yun.choi@example.com', 'passhash1', 'Standard', 'Melbourne AU', '2025-10-06 22:32:17', '2003-10-08'),
(2, 'Ana', 'Dimaano', 'ana.dimaano@example.com', 'passhash2', 'Gold', 'Melbourne AU', '2025-10-06 22:32:17', '2002-05-21'),
(3, 'Tina', 'Lin', 'tina.lin@example.com', 'passhash3', 'Standard', 'Sydney AU', '2025-10-06 22:32:17', '2001-12-09'),
(4, 'Alex', 'Kim', 'alex.kim@example.com', 'passhash4', 'Silver', 'Brisbane AU', '2025-10-06 22:32:17', '2004-03-15'),
(5, 'Sam', 'Park', 'sam.park@example.com', 'passhash5', 'Standard', 'Perth AU', '2025-10-06 22:32:17', '2005-08-25');

-- --------------------------------------------------------
-- Insert Orders
-- --------------------------------------------------------
INSERT INTO `Orders` (`OrderID`, `CustomerID`, `OrderDate`, `OrderStatus`, `PaymentStatus`, `DeliveryDate`, `DeliveryTrackingNumber`, `TotalAmount`) VALUES
(1, 1, '2025-10-06 22:32:17', 'Pending', 'Unpaid', NULL, NULL, 0.00),
(2, 2, '2025-10-06 22:32:17', 'Processing', 'Paid', '2025-10-06', 'TRK1001', 0.00),
(3, 3, '2025-10-06 22:32:17', 'Shipped', 'Paid', '2025-10-06', 'TRK1002', 0.00),
(4, 4, '2025-10-06 22:32:17', 'Processing', 'Paid', '2025-10-06', 'TRK1003', 0.00),
(5, 5, '2025-10-06 22:32:17', 'Pending', 'Unpaid', NULL, NULL, 0.00);

-- --------------------------------------------------------
-- Insert OrderDetails (now safe!)
-- --------------------------------------------------------
INSERT INTO `OrderDetails` (`OrderDetailID`, `OrderID`, `ProductID`, `Quantity`, `PriceAtPurchase`) VALUES
(1, 1, 1, 1, 1599.99),
(2, 1, 2, 2, 79.99),
(3, 2, 3, 1, 199.99),
(4, 2, 5, 1, 129.99),
(5, 3, 4, 1, 299.99),
(6, 3, 1, 1, 1599.99),
(7, 4, 2, 1, 79.99),
(8, 4, 3, 2, 199.99),
(9, 5, 5, 1, 129.99),
(10, 5, 1, 1, 1599.99);

-- --------------------------------------------------------
-- Insert Reviews
-- --------------------------------------------------------
INSERT INTO `Reviews` (`ReviewID`, `ProductID`, `CustomerID`, `Rating`, `Comment`, `ReviewDate`) VALUES
(1, 1, 1, 5, 'Great laptop for productivity', '2025-10-06 22:32:17'),
(2, 2, 1, 4, 'Smooth mouse movement', '2025-10-06 22:32:17'),
(3, 3, 2, 5, 'Excellent sound quality', '2025-10-06 22:32:17'),
(4, 4, 3, 3, 'Average battery life', '2025-10-06 22:32:17'),
(5, 5, 4, 4, 'Fast transfer speed', '2025-10-06 22:32:17');

-- --------------------------------------------------------
-- Insert Wishlist
-- --------------------------------------------------------
INSERT INTO `Wishlist` (`WishlistID`, `CustomerID`, `ProductID`, `DateAdded`) VALUES
(1, 1, 1, '2025-10-06 22:32:18'),
(2, 1, 2, '2025-10-06 22:32:18'),
(3, 1, 3, '2025-10-06 22:32:18'),
(4, 2, 4, '2025-10-06 22:32:18'),
(5, 2, 5, '2025-10-06 22:32:18'),
(6, 3, 2, '2025-10-06 22:32:18'),
(7, 3, 5, '2025-10-06 22:32:18'),
(8, 4, 1, '2025-10-06 22:32:18'),
(9, 5, 3, '2025-10-06 22:32:18'),
(10, 5, 4, '2025-10-06 22:32:18');