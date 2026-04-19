SELECT o.order_id, o.order_date, c.customer_name, p.product_name, oi.unit_price, oi.quantity, oi.discount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_total > 100
AND c.country = 'USA'
AND p.category = 'Electronics'
AND oi.unit_price > 50
AND oi.quantity > 2
AND o.order_date > '2020-01-01'
AND o.shipped_date IS NOT NULL
AND o.shipped_date < '2022-12-31'
AND o.order_total > (SELECT AVG(order_total) FROM orders)
AND c.customer_name IN (SELECT customer_name FROM customers WHERE country = 'USA' AND region = 'CA')
AND p.product_name LIKE '%Laptop%'
AND oi.discount > 0
ORDER BY o.order_total DESC, c.customer_name ASC, p.product_name DESC
LIMIT 100;

SELECT COUNT(*) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_total > 100
AND c.country = 'USA'
AND o.order_date > '2020-01-01'
AND o.shipped_date IS NOT NULL
AND o.shipped_date < '2022-12-31';

SELECT SUM(o.order_total) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_total > 100
AND c.country = 'USA'
AND o.order_date > '2020-01-01'
AND o.shipped_date IS NOT NULL
AND o.shipped_date < '2022-12-31';

SELECT c.customer_name, SUM(o.order_total) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_total > 100
AND c.country = 'USA'
AND o.order_date > '2020-01-01'
AND o.shipped_date IS NOT NULL
AND o.shipped_date < '2022-12-31'
GROUP BY c.customer_name
ORDER BY total_revenue DESC
LIMIT 10;