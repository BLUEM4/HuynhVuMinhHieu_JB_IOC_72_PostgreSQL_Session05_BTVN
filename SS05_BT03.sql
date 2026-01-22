-- [ Giỏi ] Phân tích doanh thu theo khách hàng và phát hiện khách hàng tiềm năng

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_price DECIMAL(10, 2)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10, 2)
);

INSERT INTO customers (customer_id, customer_name, city) VALUES
(1, 'Nguyễn Văn A', 'Hà Nội'),
(2, 'Trần Thị B', 'Đà Nẵng'),
(3, 'Lê Văn C', 'Hồ Chí Minh'),
(4, 'Phạm Thị D', 'Hà Nội');

INSERT INTO orders (order_id, customer_id, order_date, total_price) VALUES
(101, 1, '2024-12-20', 3000),
(102, 2, '2025-01-05', 1500),
(103, 1, '2025-02-10', 2500),
(104, 3, '2025-02-15', 4000),
(105, 4, '2025-03-01', 800);

INSERT INTO order_items (item_id, order_id, product_id, quantity, price) VALUES
(1, 101, 1, 2, 1500),
(2, 102, 2, 1, 1500),
(3, 103, 3, 5, 500),
(4, 104, 2, 4, 1000);

-- 1: Viết truy vấn hiển thị tổng doanh thu và tổng số đơn hàng của mỗi khách hàng, chỉ hiển thị khách hàng có tổng doanh thu > 2000, dùng ALIAS: total_revenue và order_count.
SELECT c.customer_id, c.customer_name, SUM(o.total_price) AS total_revenue, COUNT(o.order_id) AS order_count
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING total_revenue > 2000
ORDER BY total_revenue DESC;

-- 2: Viết truy vấn con (Subquery) để tìm doanh thu trung bình của tất cả khách hàng, sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó.
SELECT c.customer_id, c.customer_name, SUM(o.total_price) AS total_revenue
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING total_revenue > (
        SELECT AVG(customer_revenue)
        FROM 
            (SELECT SUM(total_price) AS customer_revenue
             FROM orders
             GROUP BY customer_id) AS avg_subquery
    )
ORDER BY total_revenue DESC;

-- 3: Dùng HAVING + GROUP BY để lọc ra thành phố có tổng doanh thu cao nhất.
SELECT c.city, SUM(o.total_price) AS total_revenue
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING total_revenue = (
        SELECT MAX(city_revenue)
        FROM 
            (SELECT SUM(total_price) AS city_revenue
             FROM customers AS c_inner
             JOIN orders AS o_inner ON c_inner.customer_id = o_inner.customer_id
             GROUP BY c_inner.city) AS max_subquery
    );