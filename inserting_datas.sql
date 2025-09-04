INSERT INTO Categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Groceries'),
(4, 'Furniture'),
(5, 'Books');

INSERT INTO Suppliers (supplier_id, supplier_name, contact_email) VALUES
(1, 'Tech Distributors Ltd', 'sales@techdist.com'),
(2, 'Fashion World', 'contact@fashionworld.com'),
(3, 'Fresh Farms', 'info@freshfarms.com'),
(4, 'Home Comforts Inc', 'support@homecomforts.com'),
(5, 'Readers Paradise', 'hello@readersparadise.com');

INSERT INTO Products (product_id, product_name, category_id, supplier_id, price) VALUES
(1, 'Smartphone', 1, 1, 15000.00),
(2, 'Laptop', 1, 1, 55000.00),
(3, 'T-Shirt', 2, 2, 800.00),
(4, 'Jeans', 2, 2, 1500.00),
(5, 'Rice 5kg Bag', 3, 3, 300.00),
(6, 'Dining Table', 4, 4, 12000.00),
(7, 'Bookshelf', 4, 4, 7000.00),
(8, 'The Great Adventure', 5, 5, 500.00);

INSERT INTO Inventory (inventory_id, product_id, quantity, last_updated) VALUES
(1, 1, 50, '2025-09-01'),
(2, 2, 30, '2025-09-01'),
(3, 3, 200, '2025-09-01'),
(4, 4, 150, '2025-09-01'),
(5, 5, 500, '2025-09-01'),
(6, 6, 20, '2025-09-01'),
(7, 7, 15, '2025-09-01'),
(8, 8, 100, '2025-09-01');
INSERT INTO Inventory (inventory_id, product_id, quantity, last_updated) VALUES
(9, 1, 5, '2023-09-01');

INSERT INTO Orders (order_id, product_id, order_date, quantity_ordered, total_price) VALUES
(1, 1, '2025-09-01', 2, 30000.00),
(2, 3, '2025-09-01', 5, 4000.00),
(3, 5, '2025-09-02', 10, 3000.00),
(4, 2, '2025-09-02', 1, 55000.00),
(5, 8, '2025-09-02', 3, 1500.00);

INSERT INTO Orders (order_id, product_id, order_date, quantity_ordered, total_price) VALUES
(6, 1, '2025-09-05', 8, 3000.00);