-- [ Khá ] Phân tích doanh số bán hàng theo nhóm sản phẩm

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10, 2)
);

INSERT INTO products (product_id, product_name, category) VALUES
(1, 'Laptop Dell', 'Electronics'),
(2, 'IPhone 15', 'Electronics'),
(3, 'Bàn học gỗ', 'Furniture'),
(4, 'Ghế xoay', 'Furniture');

INSERT INTO orders (order_id, product_id, quantity, total_price) VALUES
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);

-- 1 Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
SELECT p.category, SUM(o.total_price) AS total_sales, SUM(o.quantity) AS total_quantity
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;

-- 2 Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000.
SELECT p.category, SUM(o.total_price) AS total_sales, SUM(o.quantity) AS total_quantity
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;
HAVING total_sales > 2000;

-- 3 Sắp xếp kết quả theo tổng doanh thu giảm dần.
SELECT p.category, SUM(o.total_price) AS total_sales, SUM(o.quantity) AS total_quantity
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;
HAVING total_sales > 2000;
ORDER BY total_sales DESC;
-- [ Khá ] Tìm sản phẩm bán chạy nhất và so sánh doanh thu giữa các nhóm

--1: Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders.

SELECT p.product_name, SUM(o.total_price) AS total_revenue
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.total_price) = (
        SELECT 
            MAX(total_revenue)
        FROM 
            (SELECT 
                SUM(total_price) AS total_revenue
             FROM 
                orders
             GROUP BY 
                product_id) AS subquery
    );

-- 2: Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY).
SELECT p.category,SUM(o.total_price) AS total_revenue
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;