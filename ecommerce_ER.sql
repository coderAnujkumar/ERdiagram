
-- CREATE TABLE employeess (
--     id INT PRIMARY KEY AUTO_INCREMENT,
--     first_name VARCHAR(50),
--     last_name VARCHAR(50),
--     email VARCHAR(100) UNIQUE,
--     hire_date DATE,
--     salary DECIMAL(10, 2)
-- );
-- INSERT INTO employeess (first_name, last_name, email, hire_date, salary)
-- VALUES 
-- ('John', 'Doe', 'john.doe@example.com', '2021-01-15', 50000.00),
-- ('Jane', 'Smith', 'jane.smith@example.com', '2020-07-23', 55000.00),
-- ('Mike', 'Brown', 'mike.brown@example.com', '2022-03-01', 60000.00),
-- ('Emily', 'Davis', 'emily.davis@example.com', '2019-11-10', 52000.00),
-- ('Chris', 'Johnson', 'chris.johnson@example.com', '2023-02-20', 48000.00),
-- ('Anna', 'Miller', 'anna.miller@example.com', '2018-08-05', 57000.00),
-- ('David', 'Wilson', 'david.wilson@example.com', '2020-12-18', 63000.00),
-- ('Laura', 'Taylor', 'laura.taylor@example.com', '2021-06-25', 59000.00),
-- ('James', 'Anderson', 'james.anderson@example.com', '2017-04-09', 61000.00),
-- ('Sophia', 'Thomas', 'sophia.thomas@example.com', '2022-10-13', 54000.00),
-- ('Daniel', 'Jackson', 'daniel.jackson@example.com', '2021-08-29', 62000.00),
-- ('Olivia', 'White', 'olivia.white@example.com', '2019-09-17', 58000.00),
-- ('Matthew', 'Harris', 'matthew.harris@example.com', '2023-03-12', 55000.00),
-- ('Ava', 'Martin', 'ava.martin@example.com', '2018-02-28', 50000.00),
-- ('Andrew', 'Thompson', 'andrew.thompson@example.com', '2020-05-20', 60000.00),
-- ('Chloe', 'Garcia', 'chloe.garcia@example.com', '2021-09-07', 53000.00),
-- ('Ethan', 'Martinez', 'ethan.martinez@example.com', '2022-06-30', 61000.00),
-- ('Grace', 'Robinson', 'grace.robinson@example.com', '2020-01-22', 49000.00),
-- ('Benjamin', 'Clark', 'benjamin.clark@example.com', '2019-12-15', 64000.00),
-- ('Lily', 'Rodriguez', 'lily.rodriguez@example.com', '2023-07-01', 56000.00);


-- INSERT INTO employeess (first_name, last_name, email, hire_date, salary)
-- VALUES 
-- ('John', 'Doe', 'john.doe2@example.com', '2021-01-15', 50000.00),
-- ('Jane', 'Smith', 'jane.smith2@example.com', '2020-07-23', 55000.00),
-- ('John', 'Doe', 'john.doe3@example.com', '2021-01-15', 50000.00),
-- ('Emily', 'Davis', 'emily.davis2@example.com', '2019-11-10', 52000.00),
-- ('Mike', 'Brown', 'mike.brown2@example.com', '2022-03-01', 60000.00);
-- select sum(salary) as total from employeess;
-- select * from employeess;
-- ALTER TABLE employeess
-- ADD COLUMN department VARCHAR(100);
-- UPDATE employeess SET department = 'HR'           WHERE id IN (1, 6, 11, 16);
-- UPDATE employeess SET department = 'Engineering'  WHERE id IN (2, 7, 12, 17);
-- UPDATE employeess SET department = 'Sales'        WHERE id IN (3, 8, 13, 18);
-- UPDATE employeess SET department = 'Marketing'    WHERE id IN (4, 9, 14, 19);
-- UPDATE employeess SET department = 'Finance'      WHERE id IN (5, 10, 15, 20);
-- SELECT department, max(salary) AS total_salary
-- FROM employees
-- GROUP BY department;

-- select id ,first_name,last_name,email,hire_date salary,department from employeess where last_name like 'Doe';
-- First, create the database
CREATE DATABASE ERDIAGRAM;

USE ERDIAGRAM;

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Address VARCHAR(255)
);

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Price DECIMAL(10,2) NOT NULL,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    UserID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    PriceAtPurchase DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT UNIQUE,
    PaymentMethod VARCHAR(50) NOT NULL,
    PaymentDate DATE NOT NULL,
    Status VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

CREATE TABLE Shipping (
    ShippingID INT PRIMARY KEY,
    OrderID INT UNIQUE,
    Address VARCHAR(255) NOT NULL,
    Status VARCHAR(50),
    ShippedDate DATE,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
CREATE TABLE Cart (
    CartID INT PRIMARY KEY,
    UserID INT UNIQUE,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE CartItems (
    CartID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    PRIMARY KEY (CartID, ProductID),
    FOREIGN KEY (CartID) REFERENCES Cart(CartID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY,
    UserID INT,
    ProductID INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment TEXT,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);