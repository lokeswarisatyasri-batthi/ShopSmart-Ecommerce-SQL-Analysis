-- SHOPSMART E-COMMERCE DATA ANALYSIS PROJECT
-- 1. CREATE A FRESH DATABASE
DROP DATABASE IF EXISTS ecommerce_analysis;
CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;
SET SESSION cte_max_recursion_depth = 3000;
-- CREATE SIX TABLES
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender VARCHAR(20),
    age INT,
    city VARCHAR(50),
    state VARCHAR(50),
    registration_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    brand VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    CHECK (unit_price > 0),
    CHECK (cost_price > 0),
    CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    CHECK (order_status IN (
        'Delivered', 'Pending', 'Cancelled', 'Shipped'
    ))
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CHECK (quantity > 0),
    CHECK (unit_price > 0)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    CHECK (amount > 0),
    CHECK (payment_method IN (
        'UPI', 'Card', 'Net Banking', 'Cash'
    )),
    CHECK (payment_status IN (
        'Successful', 'Failed', 'Refunded'
    ))
);

CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    return_date DATE NOT NULL,
    quantity INT NOT NULL,
    return_reason VARCHAR(100),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CHECK (quantity > 0)
);


-- =========================================================
-- 3. INSERT 300 CUSTOMERS
-- =========================================================

INSERT INTO customers
(customer_id, customer_name, email, gender, age,
 city, state, registration_date)

WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 300
)

SELECT
    n,
    CONCAT('Customer_', n),
    CONCAT('customer', n, '@example.com'),
    CASE WHEN MOD(n, 2) = 0
         THEN 'Female' ELSE 'Male' END,
    18 + MOD(n, 35),

    CASE MOD(n, 5)
        WHEN 0 THEN 'Guntur'
        WHEN 1 THEN 'Hyderabad'
        WHEN 2 THEN 'Vijayawada'
        WHEN 3 THEN 'Chennai'
        ELSE 'Bengaluru'
    END,

    CASE MOD(n, 5)
        WHEN 0 THEN 'Andhra Pradesh'
        WHEN 1 THEN 'Telangana'
        WHEN 2 THEN 'Andhra Pradesh'
        WHEN 3 THEN 'Tamil Nadu'
        ELSE 'Karnataka'
    END,

    DATE_ADD('2025-01-01', INTERVAL MOD(n * 7, 365) DAY)

FROM nums;


-- =========================================================
-- 4. INSERT 100 PRODUCTS
-- =========================================================

INSERT INTO products
(product_id, product_name, category, brand,
 unit_price, cost_price, stock_quantity)

WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 100
),

product_prices AS (
    SELECT
        n,

        CASE MOD(n, 5)
            WHEN 0 THEN 'Laptop'
            WHEN 1 THEN 'Mobile'
            WHEN 2 THEN 'Headphones'
            WHEN 3 THEN 'Watch'
            ELSE 'Keyboard'
        END AS product_type,

        CASE MOD(n, 5)
            WHEN 0 THEN 45000 + MOD(n * 137, 20000)
            WHEN 1 THEN 15000 + MOD(n * 137, 15000)
            WHEN 2 THEN 1000 + MOD(n * 137, 4000)
            WHEN 3 THEN 2000 + MOD(n * 137, 5000)
            ELSE 500 + MOD(n * 137, 2500)
        END AS price

    FROM nums
)

SELECT
    n,
    CONCAT(product_type, ' Model ', n),

    CASE
        WHEN product_type IN ('Laptop', 'Mobile')
        THEN 'Electronics'
        ELSE 'Accessories'
    END,

    CASE MOD(n, 4)
        WHEN 0 THEN 'Samsung'
        WHEN 1 THEN 'Apple'
        WHEN 2 THEN 'Dell'
        ELSE 'HP'
    END,

    price,
    ROUND(price * 0.75, 2),
    10 + MOD(n * 13, 100)

FROM product_prices;


-- =========================================================
-- 5. INSERT 1000 ORDERS
-- =========================================================

INSERT INTO orders
(order_id, customer_id, order_date, order_status)

WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 1000
)

SELECT
    n,
    MOD(n * 7, 300) + 1,
    DATE_ADD('2025-01-01', INTERVAL MOD(n * 13, 365) DAY),

    CASE
        WHEN MOD(n, 20) = 0 THEN 'Cancelled'
        WHEN MOD(n, 20) = 1 THEN 'Pending'
        WHEN MOD(n, 20) = 2 THEN 'Shipped'
        ELSE 'Delivered'
    END

FROM nums;


-- =========================================================
-- 6. INSERT 2000 ORDER ITEMS
-- =========================================================

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)

WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 2000
)

SELECT
    n,
    MOD(n * 7, 1000) + 1,
    MOD(n * 13, 100) + 1,
    1 + MOD(n * 3, 5),
    p.unit_price

FROM nums

JOIN products p
    ON p.product_id = MOD(n * 13, 100) + 1;


-- =========================================================
-- 7. INSERT 1000 PAYMENTS
-- =========================================================

INSERT INTO payments
(payment_id, order_id, payment_date, amount,
 payment_method, payment_status)

SELECT
    o.order_id,
    o.order_id,
    DATE_ADD(o.order_date, INTERVAL 1 DAY),

    SUM(oi.quantity * oi.unit_price),

    CASE MOD(o.order_id, 4)
        WHEN 0 THEN 'UPI'
        WHEN 1 THEN 'Card'
        WHEN 2 THEN 'Net Banking'
        ELSE 'Cash'
    END,

    CASE
        WHEN o.order_status = 'Cancelled' THEN 'Refunded'
        WHEN o.order_status = 'Pending' THEN 'Failed'
        ELSE 'Successful'
    END

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

GROUP BY
    o.order_id,
    o.order_date,
    o.order_status;

-- 8. INSERT 100 RETURNS
INSERT INTO returns
(return_id, order_id, product_id, return_date,
 quantity, return_reason)

WITH eligible_items AS (
    SELECT
        oi.order_id,
        oi.product_id,
        o.order_date,

        ROW_NUMBER() OVER (
            ORDER BY oi.order_item_id
        ) AS rn

    FROM order_items oi

    JOIN orders o
        ON oi.order_id = o.order_id

    WHERE o.order_status IN ('Delivered', 'Shipped')
)

SELECT
    rn,
    order_id,
    product_id,
    DATE_ADD(order_date, INTERVAL 7 DAY),
    1,

    CASE MOD(rn, 4)
        WHEN 0 THEN 'Damaged product'
        WHEN 1 THEN 'Wrong item'
        WHEN 2 THEN 'Product not as expected'
        ELSE 'Quality issue'
    END

FROM eligible_items

WHERE rn <= 100;


-- =========================================================
-- 9. VERIFY RECORD COUNTS
-- =========================================================
SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM customers
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Order Items', COUNT(*) FROM order_items
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments
UNION ALL
SELECT 'Returns', COUNT(*) FROM returns;

-- 10. VERIFY ORDER STATUS
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY order_status;

-- 11. VERIFY PAYMENT STATUS
SELECT payment_status, COUNT(*) AS total_payments
FROM payments
GROUP BY payment_status
ORDER BY payment_status;

-- 12. VERIFY RETURN REASONS
SELECT return_reason, COUNT(*) AS total_returns
FROM returns
GROUP BY return_reason
ORDER BY return_reason;

-- 13. VERIFY TABLES
SHOW TABLES;
--  DATA VALIDATION
USE ecommerce_analysis;
SELECT
    'Orders without customers' AS check_name,
    COUNT(*) AS invalid_records
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL
UNION ALL
SELECT
    'Order items without orders',
    COUNT(*)
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT
    'Order items without products',
    COUNT(*)
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL
UNION ALL
SELECT
    'Payments without orders',
    COUNT(*)
FROM payments p
LEFT JOIN orders o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT
    'Returns without orders',
    COUNT(*)
FROM returns r
LEFT JOIN orders o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT
    'Returns without products',
    COUNT(*)
FROM returns r
LEFT JOIN products p
    ON r.product_id = p.product_id
WHERE p.product_id IS NULL;

-- DATASET EXPLORATION
SELECT
    'Order Status' AS analysis_type,
    order_status AS category,
    COUNT(*) AS total_records
FROM orders GROUP BY order_status
UNION ALL
SELECT
    'Payment Status',
    payment_status,
    COUNT(*)
FROM payments GROUP BY payment_status
UNION ALL
SELECT
    'Return Reason',
    return_reason,
    COUNT(*)
FROM returns GROUP BY return_reason
UNION ALL
SELECT
    'Order Date Range',
    CONCAT(
        DATE_FORMAT(MIN(order_date), '%Y-%m-%d'),
        ' to ',
        DATE_FORMAT(MAX(order_date), '%Y-%m-%d')
    ),
    COUNT(*)
FROM orders;

 -- SALES AND REVENUSE ANALYSIS
SELECT
    COUNT(*) AS successful_orders,
    SUM(amount) AS total_revenue,
    ROUND(AVG(amount), 2) AS average_order_value
FROM payments WHERE payment_status = 'Successful';
-- MONTHLY REVENUE ANALYSIS
SELECT
    MONTH(payment_date) AS month_number,
    MONTHNAME(payment_date) AS month_name,
    COUNT(*) AS successful_orders,
    SUM(amount) AS monthly_revenue
FROM payments
WHERE payment_status = 'Successful'
GROUP BY
    MONTH(payment_date),
    MONTHNAME(payment_date)
ORDER BY month_number;

-- MONTH OVER MONTH REVENUE
WITH monthly_sales AS (
    SELECT
        MONTH(payment_date) AS month_number,
        MONTHNAME(payment_date) AS month_name,
        SUM(amount) AS monthly_revenue
    FROM payments
    WHERE payment_status = 'Successful'
    GROUP BY
        MONTH(payment_date),
        MONTHNAME(payment_date)),
revenue_comparison AS (
    SELECT
        month_number,
        month_name,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY month_number
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    month_name,
    monthly_revenue,
    previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,2) AS growth_percentage
FROM revenue_comparison
ORDER BY month_number;

-- QUARTERLY SALES ANALYSIS
SELECT
    QUARTER(payment_date) AS quarter_number,
    CONCAT('Q', QUARTER(payment_date)) AS quarter_name,
    COUNT(*) AS successful_orders,
    SUM(amount) AS quarterly_revenue,
    ROUND(AVG(amount), 2) AS average_order_value
FROM payments
WHERE payment_status = 'Successful'
GROUP BY
    QUARTER(payment_date),  CONCAT('Q', QUARTER(payment_date))
ORDER BY quarter_number;

-- TOP 10 CUSTOMERS BY REVENUE
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(p.payment_id) AS successful_orders,
    SUM(p.amount) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'Successful'
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city
ORDER BY total_revenue DESC LIMIT 10;

--  Customer Retention Analysis
WITH customer_orders AS (
    SELECT
        o.customer_id,
        COUNT(*) AS total_orders
    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE p.payment_status = 'Successful'
    GROUP BY o.customer_id
),
customer_segments AS (
    SELECT
        CASE
            WHEN total_orders = 1 THEN 'One-time Customer'
            ELSE 'Repeat Customer'
        END AS customer_type,
        COUNT(*) AS total_customers
    FROM customer_orders
    GROUP BY
        CASE
            WHEN total_orders = 1 THEN 'One-time Customer'
            ELSE 'Repeat Customer'
        END
)
SELECT
    customer_type,
    total_customers,
    ROUND(
        total_customers * 100.0 /
        (SELECT COUNT(*) FROM customer_orders),
        2
    ) AS percentage
FROM customer_segments
ORDER BY total_customers DESC;
-- PRODUCT PERFORMANCE ANALYSIS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    SUM(
        oi.quantity * (oi.unit_price - p.cost_price)
    ) AS estimated_profit
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY estimated_profit DESC
LIMIT 10;
-- CATEGORY-WISE SALES AND PROFIT ANALYSIS
SELECT
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS gross_sales,
    SUM(
        oi.quantity * (oi.unit_price - p.cost_price)
    ) AS estimated_gross_profit,
    ROUND(
        SUM(oi.quantity * (oi.unit_price - p.cost_price))
        / SUM(oi.quantity * oi.unit_price) * 100,2) AS profit_margin_percentage
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.category ORDER BY gross_sales DESC;

-- RETURN ANALYSIS
SELECT
    r.return_reason,
    p.category,
    COUNT(*) AS total_return_records,
    SUM(r.quantity) AS total_quantity_returned
FROM returns r
JOIN products p
    ON r.product_id = p.product_id
GROUP BY
    r.return_reason,
    p.category
ORDER BY
    total_quantity_returned DESC;
-- RANKING PRODUCTS
WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN payments pay
        ON oi.order_id = pay.order_id
    WHERE pay.payment_status = 'Successful'
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),

ranked_products AS (
    SELECT
        product_id,
        product_name,
        category,
        total_revenue,
        RANK() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS revenue_rank,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS dense_revenue_rank
    FROM product_sales
)
SELECT *
FROM ranked_products
WHERE revenue_rank <= 5
ORDER BY category, revenue_rank;

-- CUSTOMER REVENUE RANKING
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,
        SUM(p.amount) AS total_revenue
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE p.payment_status = 'Successful'
    GROUP BY
        c.customer_id,
        c.customer_name,
        c.city
),

ranked_customers AS (
    SELECT
        customer_id,
        customer_name,
        city,
        total_revenue,

        ROW_NUMBER() OVER (
            ORDER BY total_revenue DESC
        ) AS row_num,

        RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank,

        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS dense_rank_value

    FROM customer_revenue
)

SELECT *
FROM ranked_customers
ORDER BY revenue_rank
LIMIT 20;

-- Order Status and Cancellation Analysis
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
-- Business Insights: Combined Performance Analysis
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,

    (SELECT COUNT(*) FROM orders) AS total_orders,

    (SELECT COUNT(*)
     FROM payments
     WHERE payment_status = 'Successful') AS successful_orders,

    (SELECT SUM(amount)
     FROM payments
     WHERE payment_status = 'Successful') AS total_revenue,

    (SELECT COUNT(*)
     FROM orders
     WHERE order_status = 'Cancelled') AS cancelled_orders,

    (SELECT SUM(quantity) FROM returns) AS returned_quantity,

    (SELECT COUNT(*) FROM products) AS total_products;
    
    -- Advanced SQL: Previous and Next Month Comparison
  WITH monthly_sales AS (
    SELECT
        MONTH(payment_date) AS month_number,
        MONTHNAME(payment_date) AS month_name,
        SUM(amount) AS monthly_revenue
    FROM payments
    WHERE payment_status = 'Successful'
    GROUP BY
        MONTH(payment_date),
        MONTHNAME(payment_date)
),

revenue_trends AS (
    SELECT
        month_number,
        month_name,
        monthly_revenue,

        LAG(monthly_revenue) OVER (
            ORDER BY month_number
        ) AS previous_month_revenue,

        LEAD(monthly_revenue) OVER (
            ORDER BY month_number
        ) AS next_month_revenue

    FROM monthly_sales
)

SELECT
    month_name,
    monthly_revenue,
    previous_month_revenue,
    next_month_revenue
FROM revenue_trends
ORDER BY month_number;  

-- SQL Query Optimization
EXPLAIN
SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;