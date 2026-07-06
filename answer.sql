-- Question 1
-- List all customers from the United Kingdom, showing the newest sign-ups first.
-- Answer :
    SELECT
        id,
        name,
        email,
        country,
        created_at
    FROM customers
    WHERE country = 'United Kingdom'
    ORDER BY created_at DESC;

-- Question 2
-- For each customer, display:
-- Name
-- Email
-- Total amount spent on completed orders
-- Sort the results by highest spenders first.
-- Answer :

    SELECT
        c.name,
        c.email,
        COALESCE(SUM(o.total_amount), 0) AS total_spent
    FROM customers c
    LEFT JOIN orders o
        ON c.id = o.customer_id
        AND o.status = 'completed'
    GROUP BY c.id, c.name, c.email
    ORDER BY total_spent DESC;

-- Question 3
-- Find every product that has sold more than 100 units in total (across all orders). Display:
-- Product Name
-- Total Units Sold
-- Answer :

    SELECT
        p.name AS product_name,
        SUM(oi.quantity) AS total_units_sold
    FROM products p
    INNER JOIN order_items oi
        ON p.id = oi.product_id
    GROUP BY p.id, p.name
    HAVING SUM(oi.quantity) > 100
    ORDER BY total_units_sold DESC;

-- Question 4
-- Find all customers who have never placed a completed order. This should include customers who have never placed any orders.
-- Answer :

    SELECT
        c.id,
        c.name,
        c.email
    FROM customers c
    LEFT JOIN orders o
        ON c.id = o.customer_id
        AND o.status = 'completed'
    WHERE o.id IS NULL;

-- Question 5
-- Produce a monthly revenue report (completed orders only) for the last 12 months, showing:
-- Month
-- Total Revenue
-- Answer :

    SELECT
        DATE_FORMAT(created_at, '%Y-%m') AS month,
        SUM(total_amount) AS total_revenue
    FROM orders
    WHERE status = 'completed'
    AND created_at >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
    GROUP BY DATE_FORMAT(created_at, '%Y-%m')
    ORDER BY month ASC;