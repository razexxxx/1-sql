-- Создание базы данных
CREATE DATABASE IF NOT EXISTS ecommerce_demo;
USE ecommerce_demo;

-- Создание таблиц
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) UNIQUE
);

CREATE TABLE user_roles (
    user_id INT,
    role_id INT,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    parent_id INT NULL
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(255),
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE product_descriptions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    description TEXT,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE product_images (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    url VARCHAR(500),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE brands (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE product_brands (
    product_id INT,
    brand_id INT,
    PRIMARY KEY (product_id, brand_id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (brand_id) REFERENCES brands(id)
);

CREATE TABLE warehouses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE stocks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    warehouse_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(id)
);

CREATE TABLE discounts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    percent INT
);

CREATE TABLE product_discounts (
    product_id INT,
    discount_id INT,
    PRIMARY KEY (product_id, discount_id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (discount_id) REFERENCES discounts(id)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    status VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    price DECIMAL(10,2),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    method VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id)
);

CREATE TABLE shipments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    tracking_number VARCHAR(255),
    FOREIGN KEY (order_id) REFERENCES orders(id)
);

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    user_id INT,
    rating INT,
    comment TEXT,
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE countries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE cities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_id INT,
    name VARCHAR(100),
    FOREIGN KEY (country_id) REFERENCES countries(id)
);

CREATE TABLE addresses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    city_id INT,
    address_line VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (city_id) REFERENCES cities(id)
);

CREATE TABLE tickets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    subject VARCHAR(255),
    status VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE ticket_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT,
    message TEXT,
    FOREIGN KEY (ticket_id) REFERENCES tickets(id)
);

CREATE TABLE newsletters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255)
);

CREATE TABLE newsletter_subscribers (
    newsletter_id INT,
    user_id INT,
    PRIMARY KEY (newsletter_id, user_id),
    FOREIGN KEY (newsletter_id) REFERENCES newsletters(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Вставка тестовых данных
INSERT INTO users (email, password) VALUES
('user1@test.com', 'pass'),
('user2@test.com', 'pass'),
('user3@test.com', 'pass'),
('user4@test.com', 'pass'),
('user5@test.com', 'pass');

INSERT INTO roles (name) VALUES ('ROLE_USER'), ('ROLE_ADMIN');

INSERT INTO user_roles (user_id, role_id) VALUES 
(1, 1), (2, 1), (3, 1), (1, 2);

INSERT INTO categories (name) VALUES ('Electronics'), ('Books'), ('Clothing'), ('Home & Garden');

INSERT INTO brands (name) VALUES ('Brand A'), ('Brand B'), ('Brand C'), ('Brand D');

INSERT INTO products (category_id, name, price) VALUES
(1, 'Phone', 500),
(2, 'Book', 20),
(1, 'Laptop', 1000),
(3, 'T-Shirt', 25),
(4, 'Chair', 150),
(2, 'Novel', 30),
(1, 'Tablet', 400);

INSERT INTO orders (user_id, status) VALUES 
(1, 'new'),
(1, 'processing'),
(2, 'completed'),
(3, 'new'),
(2, 'completed'),
(4, 'cancelled');

INSERT INTO order_items (order_id, product_id, price, quantity) VALUES 
(1, 1, 500, 1),
(1, 2, 20, 2),
(2, 3, 1000, 1),
(3, 4, 25, 3),
(4, 5, 150, 1),
(5, 6, 30, 2),
(6, 7, 400, 1);

INSERT INTO reviews (product_id, user_id, rating, comment) VALUES
(1, 1, 5, 'Great phone!'),
(1, 2, 4, 'Good but expensive'),
(2, 1, 5, 'Excellent book'),
(3, 2, 5, 'Perfect laptop'),
(4, 3, 3, 'Average quality');

INSERT INTO countries (name) VALUES ('USA'), ('Canada'), ('UK');

INSERT INTO cities (country_id, name) VALUES 
(1, 'New York'),
(1, 'Los Angeles'),
(2, 'Toronto');

INSERT INTO addresses (user_id, city_id, address_line) VALUES
(1, 1, '123 Main St'),
(2, 2, '456 Oak Ave'),
(3, 3, '789 Pine Rd');

INSERT INTO product_brands (product_id, brand_id) VALUES
(1, 1), (2, 2), (3, 1), (4, 3), (5, 4), (6, 2), (7, 1);

INSERT INTO discounts (name, percent) VALUES 
('Summer Sale', 10),
('Winter Discount', 15),
('Black Friday', 20);

INSERT INTO product_discounts (product_id, discount_id) VALUES
(1, 1), (3, 2), (7, 3);

INSERT INTO shipments (order_id, tracking_number) VALUES
(1, 'TRK123456'),
(2, 'TRK123457'),
(3, 'TRK123458');

INSERT INTO newsletters (title) VALUES ('Weekly Deals'), ('Monthly News');

INSERT INTO newsletter_subscribers (newsletter_id, user_id) VALUES
(1, 1), (1, 2), (2, 3);

INSERT INTO stocks (product_id, warehouse_id, quantity) VALUES
(1, 1, 100), (2, 1, 200), (3, 2, 50), (4, 2, 75), (5, 1, 30);

-- Запросы:

-- Получить список пользователей и количество их заказов
SELECT u.email, COUNT(o.id) AS order_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.email;

-- Вывести все товары с названием категории
SELECT p.name AS product_name, c.name AS category_name
FROM products p
JOIN categories c ON p.category_id = c.id;

-- Найти пользователей, у которых есть хотя бы один заказ
SELECT DISTINCT u.email
FROM users u
JOIN orders o ON u.id = o.user_id;

-- Получить список заказов с email пользователя
SELECT o.id AS order_id, u.email
FROM orders o
JOIN users u ON o.user_id = u.id;

-- Вывести товары и количество отзывов по каждому товару
SELECT p.name AS product_name, COUNT(r.id) AS review_count
FROM products p
LEFT JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name;

-- Найти все товары, у которых нет отзывов
SELECT p.name
FROM products p
LEFT JOIN reviews r ON p.id = r.product_id
WHERE r.id IS NULL;

-- Получить список пользователей и их ролей
SELECT u.email, r.name AS role_name
FROM users u
JOIN user_roles ur ON u.id = ur.user_id
JOIN roles r ON ur.role_id = r.id;

-- Найти заказы, в которых больше одной позиции
SELECT o.id AS order_id, COUNT(oi.id) AS item_count
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id
HAVING COUNT(oi.id) > 1;

-- Вывести все адреса с названием города и страны
SELECT a.address_line, c.name AS city_name, co.name AS country_name
FROM addresses a
JOIN cities c ON a.city_id = c.id
JOIN countries co ON c.country_id = co.id;

-- Получить список товаров и брендов
SELECT p.name AS product_name, b.name AS brand_name
FROM products p
JOIN product_brands pb ON p.id = pb.product_id
JOIN brands b ON pb.brand_id = b.id;

-- Посчитать количество пользователей
SELECT COUNT(*) AS user_count FROM users;

-- Найти среднюю цену товаров
SELECT AVG(price) AS average_price FROM products;

-- Посчитать количество товаров в каждой категории
SELECT c.name AS category_name, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name;

-- Найти количество заказов у каждого пользователя
SELECT u.email, COUNT(o.id) AS order_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.email;

-- Посчитать общую сумму каждого заказа
SELECT o.id AS order_id, SUM(oi.price * oi.quantity) AS total_amount
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id;

-- Найти максимальную цену товара в каждой категории
SELECT c.name AS category_name, MAX(p.price) AS max_price
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name;

-- Посчитать количество отзывов с рейтингом 5
SELECT COUNT(*) AS five_star_reviews
FROM reviews
WHERE rating = 5;

-- Найти средний рейтинг по каждому товару
SELECT p.name AS product_name, AVG(r.rating) AS avg_rating
FROM products p
LEFT JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name;

-- Посчитать количество товаров у каждого бренда
SELECT b.name AS brand_name, COUNT(pb.product_id) AS product_count
FROM brands b
LEFT JOIN product_brands pb ON b.id = pb.brand_id
GROUP BY b.id, b.name;

-- Найти пользователей, у которых больше 2 заказов
SELECT u.email, COUNT(o.id) AS order_count
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.email
HAVING COUNT(o.id) > 2;

-- Найти пользователей, у которых нет заказов
SELECT u.email
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE o.id IS NULL;

-- Найти товары, которые ни разу не покупались
SELECT p.name
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- Найти товары без скидок
SELECT p.name
FROM products p
LEFT JOIN product_discounts pd ON p.id = pd.product_id
WHERE pd.product_id IS NULL;

-- Найти категории без товаров
SELECT c.name
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
WHERE p.id IS NULL;

-- Найти пользователей без адресов
SELECT u.email
FROM users u
LEFT JOIN addresses a ON u.id = a.user_id
WHERE a.id IS NULL;

-- Найти товары без изображений
SELECT p.name
FROM products p
LEFT JOIN product_images pi ON p.id = pi.product_id
WHERE pi.id IS NULL;

-- Найти бренды, у которых нет товаров
SELECT b.name
FROM brands b
LEFT JOIN product_brands pb ON b.id = pb.brand_id
WHERE pb.brand_id IS NULL;

-- Найти заказы без отправки
SELECT o.id
FROM orders o
LEFT JOIN shipments s ON o.id = s.order_id
WHERE s.id IS NULL;

-- Найти пользователей без ролей
SELECT u.email
FROM users u
LEFT JOIN user_roles ur ON u.id = ur.user_id
WHERE ur.user_id IS NULL;

-- Найти товары, которых нет на складах
SELECT p.name
FROM products p
LEFT JOIN stocks s ON p.id = s.product_id
WHERE s.id IS NULL;

-- Найти товары дороже средней цены по магазину
SELECT p.name, p.price
FROM products p
WHERE p.price > (SELECT AVG(price) FROM products);

-- Найти пользователей, у которых количество заказов больше среднего
SELECT u.email, COUNT(o.id) AS order_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.email
HAVING COUNT(o.id) > (
    SELECT AVG(order_counts.cnt) 
    FROM (
        SELECT COUNT(o2.id) AS cnt 
        FROM orders o2 
        GROUP BY o2.user_id
    ) AS order_counts
);

-- Найти заказы с суммой больше средней суммы заказа
SELECT o.id, SUM(oi.price * oi.quantity) AS total_amount
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id
HAVING SUM(oi.price * oi.quantity) > (
    SELECT AVG(order_totals.total) 
    FROM (
        SELECT SUM(oi2.price * oi2.quantity) AS total 
        FROM order_items oi2 
        GROUP BY oi2.order_id
    ) AS order_totals
);

-- Найти товары с рейтингом выше среднего
SELECT p.name, AVG(r.rating) AS avg_rating
FROM products p
JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name
HAVING AVG(r.rating) > (
    SELECT AVG(rating) FROM reviews
);

-- Найти пользователей, которые сделали заказы на сумму больше 1000
SELECT u.email, SUM(oi.price * oi.quantity) AS total_spent
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY u.id, u.email
HAVING SUM(oi.price * oi.quantity) > 1000;

-- Найти категории, в которых товаров больше среднего количества
SELECT c.name, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name
HAVING COUNT(p.id) > (
    SELECT AVG(category_counts.cnt) 
    FROM (
        SELECT COUNT(p2.id) AS cnt 
        FROM products p2 
        GROUP BY p2.category_id
    ) AS category_counts
);

-- Найти товары, которые покупались чаще среднего
SELECT p.name, COUNT(oi.id) AS purchase_count
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name
HAVING COUNT(oi.id) > (
    SELECT AVG(item_counts.cnt) 
    FROM (
        SELECT COUNT(oi2.id) AS cnt 
        FROM order_items oi2 
        GROUP BY oi2.product_id
    ) AS item_counts
);

-- Найти пользователей, у которых есть и заказы, и отзывы
SELECT DISTINCT u.email
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN reviews r ON u.id = r.user_id;

-- Найти бренды, товары которых покупались
SELECT DISTINCT b.name
FROM brands b
JOIN product_brands pb ON b.id = pb.brand_id
JOIN products p ON pb.product_id = p.id
JOIN order_items oi ON p.id = oi.product_id;

-- Найти пользователей, которые подписаны хотя бы на одну рассылку
SELECT DISTINCT u.email
FROM users u
JOIN newsletter_subscribers ns ON u.id = ns.user_id;

-- Получить топ-5 самых продаваемых товаров
SELECT p.name, SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name
ORDER BY total_sold DESC
LIMIT 5;

-- Найти пользователей с наибольшей суммой покупок
SELECT u.email, SUM(oi.price * oi.quantity) AS total_spent
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY u.id, u.email
ORDER BY total_spent DESC;

-- Посчитать выручку по каждой категории
SELECT c.name AS category_name, SUM(oi.price * oi.quantity) AS revenue
FROM categories c
JOIN products p ON c.id = p.category_id
JOIN order_items oi ON p.id = oi.product_id
GROUP BY c.id, c.name;

-- Посчитать выручку по каждому бренду
SELECT b.name AS brand_name, SUM(oi.price * oi.quantity) AS revenue
FROM brands b
JOIN product_brands pb ON b.id = pb.brand_id
JOIN products p ON pb.product_id = p.id
JOIN order_items oi ON p.id = oi.product_id
GROUP BY b.id, b.name;

-- Найти самый популярный товар в каждой категории
SELECT c.name AS category_name, p.name AS most_popular_product, SUM(oi.quantity) AS total_sold
FROM categories c
JOIN products p ON c.id = p.category_id
JOIN order_items oi ON p.id = oi.product_id
GROUP BY c.id, c.name, p.id, p.name
HAVING SUM(oi.quantity) = (
    SELECT MAX(cat_sales.total) 
    FROM (
        SELECT SUM(oi2.quantity) AS total 
        FROM products p2 
        JOIN order_items oi2 ON p2.id = oi2.product_id 
        WHERE p2.category_id = c.id 
        GROUP BY p2.id
    ) AS cat_sales
);

-- Найти пользователей, которые покупали товары минимум из двух категорий
SELECT u.email
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
JOIN categories c ON p.category_id = c.id
GROUP BY u.id, u.email
HAVING COUNT(DISTINCT c.id) >= 2;

-- Найти заказы, в которых есть товары со скидкой
SELECT DISTINCT o.id
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
JOIN product_discounts pd ON p.id = pd.product_id;

-- Найти пользователей, которые оставили отзывы на купленные товары
SELECT DISTINCT u.email
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
JOIN reviews r ON u.id = r.user_id AND oi.product_id = r.product_id;

-- Найти товары, у которых есть и скидки, и отзывы
SELECT p.name
FROM products p
JOIN product_discounts pd ON p.id = pd.product_id
JOIN reviews r ON p.id = r.product_id;