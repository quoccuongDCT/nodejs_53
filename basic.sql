-- Tạo database
CREATE DATABASE food_app;
USE food_app;

SELECT * FROM user;
SELECT * FROM restaurant;
SELECT * FROM food_type;
SELECT * FROM food;
SELECT * FROM sub_food;
SELECT * FROM `order`;
SELECT * FROM like_res;
SELECT * FROM rate_res;


-- USER
CREATE TABLE user (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100)
);

-- RESTAURANT
CREATE TABLE restaurant (
    res_id INT PRIMARY KEY AUTO_INCREMENT,
    res_name VARCHAR(100),
    image VARCHAR(255),
    `desc` VARCHAR(255)
);

-- FOOD TYPE
CREATE TABLE food_type (
    type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(100)
);

-- FOOD
CREATE TABLE food (
    food_id INT PRIMARY KEY AUTO_INCREMENT,
    food_name VARCHAR(100),
    image VARCHAR(255),
    price FLOAT,
    `desc` VARCHAR(255),
    type_id INT,
    FOREIGN KEY (type_id) REFERENCES food_type(type_id)
);

-- SUB FOOD
CREATE TABLE sub_food (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    sub_name VARCHAR(100),
    sub_price FLOAT,
    food_id INT,
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);

-- ORDER
CREATE TABLE `order` (
    user_id INT,
    food_id INT,
    amount INT,
    code VARCHAR(50),
    arr_sub_id VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);

-- LIKE RES
CREATE TABLE like_res (
    user_id INT,
    res_id INT,
    date_like DATETIME,
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);

-- RATE RES
CREATE TABLE rate_res (
    user_id INT,
    res_id INT,
    amount INT,
    date_rate DATETIME,
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);

--Tìm 5 người đã like nhà hàng nhiều nhất
SELECT u.user_id, u.full_name, COUNT(*) AS total_like
FROM like_res lr
JOIN user u ON u.user_id = lr.user_id
GROUP BY lr.user_id
ORDER BY total_like DESC
LIMIT 5;

--Tìm 2 nhà hàng có lượt like nhiều nhất
SELECT r.res_id, r.res_name, COUNT(*) AS total_like
FROM like_res lr
JOIN restaurant r ON r.res_id = lr.res_id
GROUP BY lr.res_id
ORDER BY total_like DESC
LIMIT 2;

--Tìm người đã đặt hàng nhiều nhất
SELECT u.user_id, u.full_name, COUNT(*) AS total_order
FROM `order` o
JOIN user u ON u.user_id = o.user_id
GROUP BY o.user_id
ORDER BY total_order DESC
LIMIT 1;

--Tìm người dùng không hoạt động
SELECT *
FROM user u
WHERE u.user_id NOT IN (SELECT user_id FROM `order`)
  AND u.user_id NOT IN (SELECT user_id FROM like_res)
  AND u.user_id NOT IN (SELECT user_id FROM rate_res);

