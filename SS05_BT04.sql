-- [ Giỏi ] Phân tích doanh thu và đơn hàng của cửa hàng trực tuyến

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10, 2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10, 2)
);

-- Chèn dữ liệu vào bảng 
INSERT INTO customers (customer_name, city) VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Thị B', 'Đà Nẵng'),
('Lê Văn C', 'Hồ Chí Minh'),
('Phạm Thị D', 'Hà Nội');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-12-20', 3000.00),
(2, '2025-01-05', 1500.00),
(1, '2025-02-10', 2500.00),
(3, '2025-02-15', 4000.00),
(4, '2025-03-01', 800.00);

INSERT INTO order_items (order_id, product_name, quantity, price) VALUES
(1, 'Laptop Dell', 2, 1500.00),
(2, 'IPhone 15', 1, 1500.00),
(3, 'Bàn học gỗ', 5, 500.00),
(4, 'IPhone 15', 4, 1000.00);

-- 1: ALIAS - Hiển thị danh sách tất cả các đơn hàng với các cột: Tên khách (customer_name), Ngày đặt hàng (order_date), Tổng tiền (total_amount).
SELECT c.customer_name AS "Tên khách", o.order_date AS "Ngày đặt hàng", o.total_amount AS "Tổng tiền"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date;

-- 2: Aggregate Functions - Tính các thông tin tổng hợp: Tổng doanh thu (SUM), Trung bình (AVG), Đơn hàng lớn nhất (MAX), Nhỏ nhất (MIN), Số lượng đơn hàng (COUNT).
SELECT 
    SUM(total_amount) AS "Tổng doanh thu",
    AVG(total_amount) AS "Trung bình giá trị đơn hàng",
    MAX(total_amount) AS "Đơn hàng lớn nhất",
    MIN(total_amount) AS "Đơn hàng nhỏ nhất",
    COUNT(order_id) AS "Số lượng đơn hàng"
FROM 
    orders;

-- 3: GROUP BY / HAVING - Tính tổng doanh thu theo từng thành phố, chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000.
SELECT c.city AS "Thành phố", SUM(o.total_amount) AS "Tổng doanh thu"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000
ORDER BY "Tổng doanh thu" DESC;

-- 4: JOIN - Liệt kê tất cả các sản phẩm đã bán, kèm: Tên khách hàng, Ngày đặt hàng, Số lượng và giá (JOIN 3 bảng customers, orders, order_items).
SELECT 
    c.customer_name AS "Tên khách hàng",
    o.order_date AS "Ngày đặt hàng",
    oi.product_name AS "Tên sản phẩm",
    oi.quantity AS "Số lượng",
    oi.price AS "Giá"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
ORDER BY o.order_date;

-- 5: Subquery - Tìm tên khách hàng có tổng doanh thu cao nhất (dùng SUM(total_amount) trong subquery để tìm MAX).
SELECT c.customer_name AS "Tên khách hàng"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING 
    SUM(o.total_amount) = (
        SELECT MAX(customer_revenue)
        FROM 
            (SELECT SUM(total_amount) AS customer_revenue
             FROM orders
             GROUP BY customer_id
            ) AS subquery_max
);

-- 6: UNION và INTERSECT - Dùng UNION để hiển thị danh sách tất cả thành phố có khách hàng hoặc có đơn hàng;
---Dùng INTERSECT để hiển thị các thành phố vừa có khách hàng vừa có đơn hàng.
-- Thành phố có khách hàng
SELECT DISTINCT city AS "Thành phố"
FROM customers
UNION

-- Thành phố có đơn hàng 
SELECT DISTINCT c.city AS "Thành phố"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;