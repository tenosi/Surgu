-- Active: 1797251640228@@127.0.0.1@5432@prak
-- Active: 1797251640228@@127.0.0.1@5432@prak-- Active: 1790276235061@@127.0.0.1@5432-- Active: 1790276235061@@127.0.0.1@5432
BEGIN;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0) -- Количество на складе
);

CREATE TABLE order_history (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products (product_id),
    quantity_changed INT NOT NULL,
    notes VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (product_id, name, quantity) VALUES
(1, 'Ноутбук', 20),
(2, 'Смартфон', 50);
COMMIT;
--Продали 5 ноутбуков 
BEGIN;
UPDATE products
SET quantity = quantity - 5
WHERE product_id = 1;

INSERT INTO order_history (product_id, quantity_changed, notes)
VALUES (1, -5, 'Продали 5 Ноутбуков');

COMMIT

--Проверка
SELECT product_id, name, quantity
FROM products
WHERE product_id = 1;

SELECT log_id, product_id, quantity_changed, notes, created_at
FROM order_history
WHERE product_id = 1;

--Неудачная продажа 
BEGIN;

INSERT INTO order_history (product_id, quantity_changed, notes)
VALUES (2, -100, 'Пробуем списать 100 смарфтон');

UPDATE products
SET quantity = quantity - 100
WHERE product_id = 2;

ROLLBACK;

--Проверка
SELECT product_id, name, quantity
FROM products
WHERE product_id = 2;

SELECT log_id, product_id, quantity_changed, notes, created_at
FROM order_history
WHERE product_id = 2;

SELECT log_id, product_id, quantity_changed, notes, created_at
FROM order_history
WHERE product_id = 1;

--Делаем откат

BEGIN;

UPDATE products
SET quantity = quantity - 2
WHERE product_id = 1;

ROLLBACK;

SELECT product_id, name, quantity
FROM products
WHERE product_id = 1;

--Уровень изоляции (не разобрался)

