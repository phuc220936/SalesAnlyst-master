-- Tạo database
CREATE DATABASE RetailDB;
GO

USE RetailDB;
GO

-- Tạo bảng products
CREATE TABLE products (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    created_at DATETIME DEFAULT GETDATE(),
    category NVARCHAR(255),
    ean NVARCHAR(50),
    price FLOAT,
    quantity INT DEFAULT 5000,
    rating FLOAT,
    title NVARCHAR(255),
    vendor NVARCHAR(255)
);
GO

-- Tạo bảng users
CREATE TABLE users (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    created_at DATETIME DEFAULT GETDATE(),
    name NVARCHAR(255),
    email NVARCHAR(255),
    address NVARCHAR(500),
    city NVARCHAR(255),
    state NVARCHAR(100),
    zip NVARCHAR(20),
    birth_date DATE,
    latitude FLOAT,
    longitude FLOAT,
    password NVARCHAR(255),
    source NVARCHAR(100)
);
GO

-- Tạo bảng orders
CREATE TABLE orders (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    created_at DATETIME DEFAULT GETDATE(),
    user_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    discount FLOAT DEFAULT 0,
    quantity INT,
    subtotal FLOAT,
    tax FLOAT,
    total FLOAT,
    CONSTRAINT FK_Orders_Users FOREIGN KEY (user_id) REFERENCES users(id),
    CONSTRAINT FK_Orders_Products FOREIGN KEY (product_id) REFERENCES products(id)
);
GO

-- Tạo bảng reviews
CREATE TABLE reviews (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    created_at DATETIME DEFAULT GETDATE(),
    reviewer NVARCHAR(255),
    product_id BIGINT NOT NULL,
    rating INT,
    body NVARCHAR(MAX),
    CONSTRAINT FK_Reviews_Products FOREIGN KEY (product_id) REFERENCES products(id)
);
GO
