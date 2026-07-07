USE flipcart;

-- ========== Section A ==========

-- A1. c
-- A2. b
-- A3. b
-- A4. c
-- A5. b
-- A6. c
-- A7. b
-- A8. c 

-- ========== Section B ==========

-- B1. 8

SELECT COUNT(*)
FROM products
WHERE category = 'Electronics';

-- B2. 11

SELECT *
FROM products
WHERE price BETWEEN 1000 AND 3000;

-- B3. The silent patient

SELECT product_name
FROM products
WHERE category = 'Books'
AND price < 400
ORDER BY price DESC
LIMIT 1;

-- B4. Returns 3 rows

SELECT *
FROM products
WHERE avg_rating IS NULL;

-- B5. Returns 499.00

SELECT MAX(price)
FROM products
WHERE category = 'Books';

-- B6. Returns:
-- Electronics - 7
-- Apparel - 6
-- Home - 5

SELECT category, COUNT(*)
FROM products
WHERE is_active = TRUE
GROUP BY category
HAVING COUNT(*) > 4;

-- B7. Returns:

-- Nykaa Matte Lipstick - Mid
-- Lakme Eye Liner - Budget
-- Mamaearth Face Wash - Budget
-- WOW Skin Vitamin C Serum - Mid

SELECT product_name,
       CASE
           WHEN price < 500 THEN 'Budget'
           WHEN price < 5000 THEN 'Mid'
           ELSE 'Premium'
       END AS tier
FROM products
WHERE category = 'Beauty';

-- B8. Returns:

-- JBL Flip 6 Speaker - 4.30
-- WOW Skin Vitamin C Serum - 4.50

SELECT product_name,
       COALESCE(avg_rating, 0) AS rating
FROM products
WHERE stock_quantity = 0;


-- ========== Section C ==========

-- C1

SELECT *
FROM products;

-- C2

SELECT product_name, price
FROM products
WHERE category = 'Books';

-- C3

SELECT *
FROM products
WHERE price > 10000
ORDER BY price DESC;

-- C4

SELECT product_name, price
FROM products
WHERE category = 'Electronics'
ORDER BY price DESC
LIMIT 5;

-- C5

SELECT *
FROM products
WHERE category IN ('Electronics', 'Apparel');

-- C6

SELECT *
FROM products
WHERE price BETWEEN 500 AND 2000;

-- C7

SELECT *
FROM products
WHERE product_name LIKE '%Watch%';

-- C8

SELECT *
FROM products
WHERE brand LIKE 'S%';

-- C9

SELECT DISTINCT category
FROM products;

-- C10

SELECT COUNT(*)
FROM products;

-- C11

SELECT AVG(price)
FROM products
WHERE category = 'Books';

-- C12

SELECT MAX(price), MIN(price)
FROM products;

-- C13

SELECT category, COUNT(*)
FROM products
GROUP BY category;

-- C14

SELECT category, SUM(stock_quantity)
FROM products
GROUP BY category;

-- C15

SELECT category, AVG(price)
FROM products
GROUP BY category
ORDER BY AVG(price) DESC;

-- C16

SELECT brand, COUNT(*), AVG(price)
FROM products
GROUP BY brand
HAVING COUNT(*) > 1;

-- C17

SELECT category
FROM products
WHERE is_active = TRUE
GROUP BY category
HAVING COUNT(*) > 4;

-- C18

SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- C19

SELECT category, AVG(price)
FROM products
GROUP BY category
HAVING AVG(price) > 2000;

-- C20

SELECT *
FROM products
WHERE avg_rating IS NULL;

-- C21

SELECT product_name,
COALESCE(avg_rating, 'New Launch') AS rating
FROM products;

-- C22

SELECT product_name,
CASE
    WHEN price < 1000 THEN 'Budget'
    WHEN price < 10000 THEN 'Mid'
    ELSE 'Premium'
END AS price_tier
FROM products;

-- C23

SELECT category,
COUNT(*) AS total_products,
SUM(CASE WHEN price >= 10000 THEN 1 ELSE 0 END) AS premium_products
FROM products
GROUP BY category;

-- C24

SELECT
    category,
    COUNT(*) AS total_products,
    SUM(CASE WHEN is_active = TRUE THEN 1 ELSE 0 END) AS active_products,
    AVG(price) AS average_price,
    CASE
        WHEN AVG(price) < 1500 THEN 'Cheap'
        WHEN AVG(price) < 10000 THEN 'Standard'
        ELSE 'Luxury'
    END AS category_tier
FROM products
GROUP BY category
HAVING COUNT(*) >= 3
ORDER BY AVG(price) DESC;