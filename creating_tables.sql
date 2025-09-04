CREATE DATABASE retail_management_system;
USE retail_management_system;

CREATE TABLE Products (
	product_id INT PRIMARY KEY,
	product_name VARCHAR(50),
    category_id INT,
    supplier_id INT,
	price DECIMAL,
    FOREIGN KEY(category_id) REFERENCES Categories (category_id) 
    ON DELETE SET NULL,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers (supplier_id)
    ON DELETE SET NULL
);

CREATE TABLE Categories (
	category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE Suppliers (
	supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(50),
    contact_email VARCHAR(100)
);

CREATE TABLE Inventory (
	inventory_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    last_updated DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
    ON DELETE SET NULL
);

CREATE TABLE Orders (
	order_id INT PRIMARY KEY,
    product_id INT,
    order_date DATE,
    quantity_ordered INT,
    total_price DECIMAL,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
    ON DELETE SET NULL
);