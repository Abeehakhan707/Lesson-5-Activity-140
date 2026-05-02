DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Products;

CREATE TABLE Customers (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT,
    country TEXT
);

CREATE TABLE Products (
    product_id TEXT PRIMARY KEY,
    product_name TEXT
);

CREATE TABLE Orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT,
    product_id TEXT,
    export_country TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers (customer_id, customer_name, country) VALUES
('C001', 'Ali', 'Pakistan'),
('C002', 'Areeba', 'UAE'),
('C003', 'Zara', 'UK'),
('C004', 'Aqsa Noor', 'Canada'),
('C005', 'Amor', 'Italy'),
('C006', 'Aron', 'USA');

INSERT INTO Products (product_id, product_name) VALUES
('P001', 'Laptop'),
('P002', 'Mobile'),
('P003', 'Tablet');

INSERT INTO Orders (order_id, customer_id, product_id, export_country) VALUES
('O001', 'C001', 'P001', 'USA'),
('O002', 'C002', 'P002', 'Germany'),
('O003', 'C004', 'P003', 'Australia'),
('O004', 'C001', 'P002', 'UAE'),
('O005', 'C005', 'P001', 'France'),
('O006', 'C006', 'P003', 'Turkey');

SELECT DISTINCT 
    c.customer_name,
    p.product_name,
    o.export_country
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE c.customer_name LIKE 'A%'
   OR c.customer_name LIKE '%or%'
ORDER BY c.customer_name ASC;