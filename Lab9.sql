CREATE DATABASE IF NOT EXISTS amazon_store ;

USE amazon_store;

CREATE TABLE IF NOT EXISTS category(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(30)  NOT NULL
);


CREATE TABLE IF NOT EXISTS product(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(30)  NOT NULL,
    product_price DOUBLE,
    product_type VARCHAR(15) CHECK (product_type IN('New', 'Outlet','Used')),
    category_id INT,
    FOREIGN KEY (category_id)
        REFERENCES category(category_id)
);

CREATE TABLE IF NOT EXISTS merchant(
    merchant_id INT PRIMARY KEY,
    merchant_name VARCHAR(30)  NOT NULL
);

CREATE TABLE IF NOT EXISTS merchant_stock(
    merchant_stock_id INT PRIMARY KEY,
    stock INT DEFAULT (10),
     product_id INT,
     merchant_id INT,
    CONSTRAINT merchant_stock_FK1 FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT merchant_stock_FK2 FOREIGN KEY (merchant_id) REFERENCES merchant(merchant_id)
);

CREATE TABLE IF NOT EXISTS user(
    user_id INT PRIMARY KEY,
    username VARCHAR(20)  NOT NULL,
    password VARCHAR(20) NOT NULL ,
    email VARCHAR(40) NOT NULL ,
    role VARCHAR(15) CHECK (role IN('Customer', 'Admin')),
    balance DOUBLE ,
    points INT,
    coubon VARCHAR(10) ,
    is_discount_apply BOOLEAN DEFAULT (false),
    product_id INT,
    FOREIGN KEY (product_id)
        REFERENCES product(product_id)
);

SHOW TABLES ;

SHOW COLUMNS FROM user; -- يعرض تفاصيل لكل كولوم

