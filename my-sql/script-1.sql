SELECT * 
FROM bakery.customers
WHERE (state = 'PA' OR city = 'New York') AND total_money_spent > 1000
;

SELECT * 
FROM bakery.customers
WHERE NOT (total_money_spent > 1000 AND state = 'TX')
;

SELECT * 
FROM bakery.products
WHERE units_in_stock < 30
;

SELECT *
FROM bakery.customer_orders
WHERE tip is not null
;

SELECT *
FROM bakery.customers
WHERE state NOT IN ('PA', 'NY', 'TX')
;

SELECT *
FROM bakery.customers
WHERE birth_date BETWEEN '1980-01-01' AND '1999-12-31'
;

SELECT *
FROM bakery.customers
WHERE state NOT LIKE '%A'
ORDER BY total_money_spent DESC
;

SELECT *
FROM bakery.customers
WHERE first_name LIKE '_a%'
ORDER BY total_money_spent DESC
;

SELECT *
FROM bakery.customers
ORDER BY state, total_money_spent DESC
;

SELECT *
FROM bakery.customers
ORDER BY total_money_spent DESC
LIMIT 6

SELECT *
FROM bakery.customers
ORDER BY total_money_spent DESC
LIMIT 4, 2
;

SELECT product_name AS 'Goodie Name', units_in_stock AS 'Available Units'
FROM bakery.products p
;