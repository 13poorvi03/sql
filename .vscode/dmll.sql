INSERT INTO customers
(
    first_name,
    last_name,
    email,
    phone,
    city,
    country
)
VALUES
(
    'poorvi',
    'sharma',
    'poorviexample24@gmail.com',
    '7808092005',
    'jabalpur',
    'India'
);

SELECT * FROM customers;
SELECT employee_id, first_name
FROM employees
ORDER BY employee_id;

INSERT INTO categories
(
    category_name,
    description
)
VALUES
('Dairy', 'Diary products'),
('Gym','Gym products'),
('Cold drinks','cold drinks description');

SELECT * FROM categories;

UPDATE products
SET stock_quantity = 50
WHERE product_id = 1;

SELECT * FROM products;


UPDATE products
SET is_active = FALSE;

UPDATE products
SET price = price + 100;

UPDATE products
SET price = price + 200
WHERE product_id = 3;


SELECT * FROM orders;

SELECT * FROM order_items 
WHERE order_id = 1;

DELETE FROM orders
WHERE order_id = 1;