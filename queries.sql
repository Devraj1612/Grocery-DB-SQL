-- 1. List all orders with customer and delivery status
SELECT o.order_id, c.name AS customer, o.status, d.delivery_status, d.delivery_time
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
LEFT JOIN Deliveries d ON o.order_id = d.order_id;

-- 2. Top Selling Products
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 5;

-- 3. Daily Sales Report
SELECT DATE(order_date) AS order_day, SUM(oi.total_price) AS total_sales
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY DATE(order_date)
ORDER BY order_day;

-- 4. Customer’s Total Spending
SELECT c.name, SUM(oi.total_price) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.name
ORDER BY total_spent DESC;

-- 5. Low Stock Products
SELECT product_name, stock_quantity
FROM Products
WHERE stock_quantity < 20;
