-- PRODUCT QUERIES (Updated for Normalized Schema)

-- ==========================================
-- Query 1
-- Get all products
-- ==========================================

SELECT *
FROM Products;


-- ==========================================
-- Query 2
-- Find products under a specific category
-- ==========================================

SELECT
    p.product_name,
    c.category_name
FROM Products p
JOIN ProductCategories pc
    ON p.product_id = pc.product_id
JOIN Categories c
    ON pc.category_id = c.category_id
WHERE c.category_name = 'Electronics';


-- ==========================================
-- Query 3
-- Find supplier details for each product
-- ==========================================

SELECT
    p.product_name,
    s.supplier_name,
    s.supplier_phone
FROM Products p
JOIN Suppliers s
    ON p.supplier_id = s.supplier_id;


-- ==========================================
-- Query 4
-- Find products with low stock
-- ==========================================

SELECT
    p.product_name,
    i.stock_quantity,
    i.warehouse_location
FROM Products p
JOIN Inventory i
    ON p.product_id = i.product_id
WHERE i.stock_quantity < 10;