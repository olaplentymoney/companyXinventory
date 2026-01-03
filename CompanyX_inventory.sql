-- create table users
CREATE TABLE Users (
    user_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    contact VARCHAR(255),
    gender ENUM('male', 'female'),
    phone_number VARCHAR(15),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id)
);


-- create table Roles
CREATE TABLE Roles (
    role_id INT NOT NULL,
    description VARCHAR(255) NOT NULL,
    role ENUM('Admin', 'User') NOT NULL,
    PRIMARY KEY (role_id)
);


-- create table user_roles
CREATE TABLE user_roles (
    user_id INT NOT NULL,
    role_id INT NOT NULL,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (role_id) REFERENCES Roles(role_id)
);

-- create table Category
CREATE TABLE Category (
    category_id INT NOT NULL,
    name VARCHAR(120) NOT NULL,
    description VARCHAR(255),
    PRIMARY KEY (category_id)
);


-- create table Products
CREATE TABLE Products (
    product_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    size ENUM('Small', 'Medium', 'Large'),
    description VARCHAR(255),
    expiration DATE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    category_id INT NOT NULL,
    PRIMARY KEY (product_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- create table Order_table
CREATE TABLE Order_table (
    order_id INT NOT NULL,
    user_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    approval ENUM('Approved', 'Rejected', 'Pending') DEFAULT 'Pending',
    PRIMARY KEY (order_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);



-- create table Order_items
CREATE TABLE order_items (
    order_items_id INT NOT NULL,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price FLOAT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_items_id),
    FOREIGN KEY (order_id) REFERENCES Order_table(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


-- INSERT INTO table1 
-- (field1, field2) 
-- VALUES (value1, value2);

-- insert into Users
INSERT INTO Users 
(user_id, name, email, password, contact, gender, phone_number) VALUES
(1, 'John Doe', 'john.doe@email.com', 'pass123', 'Lagos', 'male', '08030000001'),
(2, 'Mary Jane', 'mary.jane@email.com', 'pass123', 'Abuja', 'female', '08030000002'),
(3, 'Peter Obi', 'peter.obi@email.com', 'pass123', 'Onitsha', 'male', '08030000003'),
(4, 'Aisha Bello', 'aisha.bello@email.com', 'pass123', 'Ilorin', 'female', '08030000004'),
(5, 'Samuel Ade', 'samuel.ade@email.com', 'pass123', 'Ibadan', 'male', '08030000005');



-- insert into Roles
INSERT INTO Roles (role_id, description, role) VALUES
(1, 'System administrator', 'Admin'),
(2, 'Standard user', 'User'),
(3, 'Support staff', 'Admin'),
(4, 'Content manager', 'Admin'),
(5, 'Guest user', 'User');



-- insert into Category
INSERT INTO Category (category_id, name, description) VALUES
(1, 'Beverages', 'Drinks and refreshments'),
(2, 'Snacks', 'Quick bite food items'),
(3, 'Electronics', 'Electronic devices'),
(4, 'Groceries', 'Household food items'),
(5, 'Stationery', 'Office and school supplies');



-- insert into Products
INSERT INTO Products 
(product_id, name, size, description, expiration, category_id) VALUES
(1, 'Coca Cola', 'Small', 'Soft drink bottle', '2026-01-10', 1),
(2, 'Potato Chips', 'Medium', 'Salted snack chips', '2025-12-15', 2),
(3, 'Bluetooth Speaker', 'Large', 'Portable wireless speaker', '2028-06-30', 3),
(4, 'Rice Bag', 'Large', '50kg long grain rice', '2026-09-01', 4),
(5, 'A4 Notebook', 'Medium', '100 pages notebook', '2027-03-20', 5);



-- insert into Order_table
INSERT INTO Order_table (order_id, user_id, approval) VALUES
(1, 1, 'Approved'),
(2, 2, 'Pending'),
(3, 3, 'Rejected'),
(4, 4, 'Approved'),
(5, 5, 'Pending');


-- insert into Order_items
INSERT INTO order_items 
(order_items_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 3, 500.00),
(2, 1, 2, 2, 1200.00),
(3, 2, 3, 1, 35000.00),
(4, 3, 4, 5, 45000.00),
(5, 4, 5, 10, 800.00);


-- insert into user_roles
INSERT INTO user_roles (user_id, role_id) VALUES
(1, 1),
(1, 4),
(2, 2),
(3, 2),
(4, 3);


-- select all Users
select * from Users;

-- update a Products
update Products 
set name = 'Milk',
	description = 'Dairy'
where product_id = 3;

-- Get users and their roles
SELECT u.user_id, u.name, r.role, r.description
FROM Users u
JOIN user_roles ur ON u.user_id = ur.user_id
JOIN Roles r ON ur.role_id = r.role_id;

-- Get products with their categories
SELECT p.product_id, p.name AS product_name, c.name AS category_name
FROM Products p
JOIN Category c ON p.category_id = c.category_id;

-- Get orders with the user who placed them
SELECT o.order_id, u.name, o.approval, o.created_at
FROM Order_table o
JOIN Users u ON o.user_id = u.user_id;


-- Get orders with products and quantities
SELECT o.order_id, p.name AS product_name, oi.quantity, oi.unit_price
FROM Order_table o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;

-- Delete orders items
DELETE FROM order_items
WHERE order_id = 1;


-- Left join
SELECT u.name, o.order_id
FROM Users u
LEFT JOIN Order_table o ON u.user_id = o.user_id;

