/* Data Definition Language */
CREATE TABLE Products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0)
);

CREATE TABLE Sales (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES Products(id) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0)
);

INSERT INTO Products (name, price)
VALUES ('Laptop', 1000), ('Phone', 600), ('Tablet', 400);

INSERT INTO Sales (product_id, quantity)
VALUES (1, 5), (2, 10), (3, 7), (1, 3);

/* Mencari Total Penjualan dari Masing-Masing Produk yang Minimal Terjual 7 Unit */
WITH product_sales AS (
    SELECT
        Products.id,
        Products.name,
        Products.price,
        SUM(Sales.quantity) AS total_quantity,
        SUM(Sales.quantity * Products.price) AS total_sales
    FROM Products
    JOIN Sales
        ON Products.id = Sales.product_id
    GROUP BY Products.id, Products.name
)
SELECT
    name,
    total_quantity
FROM product_sales
WHERE total_quantity >= 7
ORDER BY total_quantity DESC;