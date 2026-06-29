-- ===========================
-- Suppliers
-- ===========================

CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(20),
    supplier_email VARCHAR(100) UNIQUE
);

-- ===========================
-- Products
-- ===========================

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INT,
    price DECIMAL(10,2),

    FOREIGN KEY (supplier_id)
        REFERENCES Suppliers(supplier_id)
);

-- ===========================
-- Categories
-- ===========================

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL
);

-- ===========================
-- Product Categories
-- ===========================

CREATE TABLE ProductCategories (
    product_id INT,
    category_id INT,

    PRIMARY KEY (product_id, category_id),

    FOREIGN KEY (product_id)
        REFERENCES Products(product_id),

    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id)
);

-- ===========================
-- Tags
-- ===========================

CREATE TABLE Tags (
    tag_id INT PRIMARY KEY,
    tag_name VARCHAR(100) UNIQUE
);

-- ===========================
-- Product Tags
-- ===========================

CREATE TABLE ProductTags (
    product_id INT,
    tag_id INT,

    PRIMARY KEY(product_id, tag_id),

    FOREIGN KEY(product_id)
        REFERENCES Products(product_id),

    FOREIGN KEY(tag_id)
        REFERENCES Tags(tag_id)
);

-- ===========================
-- Inventory
-- ===========================

CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT,
    warehouse_location VARCHAR(100),
    stock_quantity INT,

    FOREIGN KEY(product_id)
        REFERENCES Products(product_id)
);