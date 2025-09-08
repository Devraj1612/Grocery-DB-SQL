-- Trigger to reduce stock after inserting into Order_Items
DELIMITER $$
CREATE TRIGGER reduce_stock AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END$$
DELIMITER ;

-- View: Customer Order History
CREATE VIEW CustomerOrderHistory AS
SELECT c.name AS customer, o.order_id, o.order_date, p.product_name, oi.quantity, oi.total_price
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;

-- Procedure: Get Monthly Sales Report
DELIMITER $$
CREATE PROCEDURE MonthlySalesReport(IN monthNum INT, IN yearNum INT)
BEGIN
    SELECT DATE(o.order_date) AS day, SUM(oi.total_price) AS daily_sales
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    WHERE MONTH(o.order_date) = monthNum AND YEAR(o.order_date) = yearNum
    GROUP BY DATE(o.order_date)
    ORDER BY day;
END$$
DELIMITER ;
