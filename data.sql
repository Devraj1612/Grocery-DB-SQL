-- Insert Customers
INSERT INTO Customers (name, email, phone, address) VALUES
('Ravi Kumar', 'ravi@example.com', '9876543210', 'Bangalore'),
('Sneha Reddy', 'sneha@example.com', '9876543211', 'Hyderabad'),
('Amit Sharma', 'amit@example.com', '9876543212', 'Delhi');

-- Insert Categories
INSERT INTO Categories (category_name) VALUES
('Fruits'), ('Vegetables'), ('Dairy'), ('Snacks');

-- Insert Products
INSERT INTO Products (product_name, category_id, price, stock_quantity) VALUES
('Apple', 1, 120, 50),
('Banana', 1, 40, 100),
('Tomato', 2, 30, 80),
('Milk', 3, 60, 30),
('Chips', 4, 20, 200);

-- Insert Orders
INSERT INTO Orders (customer_id, status) VALUES
(1, 'Confirmed'),
(2, 'Pending');

-- Insert Order Items
INSERT INTO Order_Items (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 240),   -- 2 Apples
(1, 4, 1, 60),    -- 1 Milk
(2, 2, 5, 200);   -- 5 Bananas

-- Insert Delivery Partners
INSERT INTO Delivery_Partners (name, phone, vehicle_number) VALUES
('Arun Das', '9000011111', 'KA01AB1234'),
('Meena Gupta', '9000011112', 'TS05CD5678');

-- Insert Deliveries
INSERT INTO Deliveries (order_id, partner_id, delivery_status, delivery_time) VALUES
(1, 1, 'Delivered', NOW());
