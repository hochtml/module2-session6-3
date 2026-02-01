CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category_id INT
);
-- Tìm các sản phẩm có giá nằm trong một khoảng cụ thể
SELECT *
FROM products
WHERE price BETWEEN 10000000 AND 20000000;

-- Tìm các sản phẩm có tên chứa một chuỗi ký tự nhất định
SELECT *
FROM products
WHERE product_name LIKE '%Iphone%';

-- Tính giá trung bình của sản phẩm cho mỗi danh mục
SELECT category_id, AVG(price) AS avg_price
FROM products
GROUP BY category_id;

-- Tìm những sản phẩm có giá cao hơn mức giá trung bình của toàn bộ sản phẩm
SELECT *
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- Tìm sản phẩm có giá thấp nhất cho từng danh mục
SELECT p.*
FROM products p
INNER JOIN (
    SELECT category_id, MIN(price) AS min_price
    FROM products
    GROUP BY category_id
) AS sub
ON p.category_id = sub.category_id AND p.price = sub.min_price;