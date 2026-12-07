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

SELECT product_name AS 'Goodie Name', units_in_stock * sale_price AS total_value
FROM bakery.products p
ORDER BY total_value DESC
;

SELECT sale_price, ROUND(sale_price, 1) AS rounded_price
FROM bakery.products;

SELECT ROUND(123.456789, 2);

SELECT sale_price, CEILING(sale_price) AS ceiling_price
FROM bakery.products;

SELECT sale_price, FLOOR(sale_price) AS floor_price, CEILING(sale_price) AS ceiling_price
FROM bakery.products;

SELECT ABS(4.6);
SELECT ABS(-3.8);

SELECT 
    LOWER(first_name) AS lower_first_name, 
    UPPER(last_name) AS upper_last_name, 
    LENGTH(first_name) AS name_length
FROM bakery.customers
ORDER BY name_length DESC;

SELECT '    sky   ', TRIM('    sky   '), LTRIM('    sky   '), RTRIM('    sky   ');

SELECT LEFT('Alexei', 4);

SELECT first_name, LEFT(first_name, 2) AS first_letters, UPPER(RIGHT(first_name, 3)) AS last_letters, SUBSTRING(first_name, 2, 3) AS middle_letters
FROM bakery.customers;

SELECT first_name, REPLACE(first_name, 'a', 'z')
FROM bakery.customers;
SELECT first_name, LOCATE('a', first_name) as position_of_a, SUBSTRING(first_name, LOCATE('a', first_name), 2) AS two_after_a
FROM bakery.customers;

SELECT 
    first_name, 
    phone,
    SUBSTRING(phone, 1, 3) AS area_code,
    SUBSTRING(phone, 5, 3) AS central_office_code,
    SUBSTRING(phone, 9, 4) AS line_number,
    CONCAT(SUBSTRING(phone, 1, 3), SUBSTRING(phone, 5, 3), SUBSTRING(phone, 9, 4)) AS concatenated_phone
FROM bakery.customers;

SELECT NOW(), CURDATE(), CURTIME();

SELECT 
YEAR(NOW()),
MONTH(NOW()),
DAY(NOW());

SELECT first_name,
birth_date,
YEAR(birth_date) AS birth_year
FROM bakery.customers;

SELECT *
FROM bakery.customer_orders;
;

SELECT DAYNAME(NOW());
SELECT MONTHNAME(NOW());
SELECT WEEKDAY(NOW());
SELECT QUARTER(NOW());
SELECT WEEK(NOW());
SELECT DAYOFMONTH(NOW());
SELECT DAYOFWEEK(NOW());
SELECT DAYOFYEAR(NOW());
SELECT WEEKOFYEAR(NOW());
SELECT TIMESTAMP(NOW());
SELECT UNIX_TIMESTAMP(NOW());
SELECT DATE_ADD(NOW(), INTERVAL 1 DAY);
SELECT DATE_SUB(NOW(), INTERVAL 1 DAY);

SELECT 
    birth_date, 
    DATE_FORMAT(birth_date, '%D %M %Y') AS formatted_birth_date,
    DATE_FORMAT(birth_date, '%Y-%m-%d') AS iso_formatted_birth_date
FROM bakery.customers;

# IF statement example
SELECT first_name,
       birth_date,
       IF(YEAR(birth_date) < 1990, 'Born before 1990', 'Born in or after 1990') AS birth_category
FROM bakery.customers;

SELECT 
    order_id,
    tip,
    IF(tip = 1, "Cheap.", 
        IF (tip > 1, 'Amazing!', 'Oh nooo...')) as tip_result
FROM bakery.customer_orders;


# CASE statement example

SELECT 
    order_id,
    tip,
    CASE 
        WHEN tip = 1 THEN 'Just dollar.'
        WHEN tip > 1 THEN 'COOL!'
        ELSE 'Oh well.. okay...'
    END AS tip_result
FROM bakery.customer_orders;

SELECT 
    units_in_stock,
    CASE 
        WHEN units_in_stock < 20 THEN 'ORDER NOW'
        WHEN units_in_stock BETWEEN 21 AND 50 THEN 'Check in 3 days'
        ELSE 'IN STOCK'
    END AS stock_status

FROM bakery.products


# Cast and Convert examples
SELECT 
    first_name,
    birth_date,
    CAST(birth_date AS CHAR) AS birth_date_as_char,
    CONVERT(birth_date, CHAR) AS birth_date_as_char_convert
FROM bakery.customers;


SELECT MONTHNAME(CAST("2001-05-12" AS DATETIME));

SELECT birth_date, CAST(birth_date AS DATETIME) AS birth_date_as_datetime
FROM bakery.customers;

SELECT birth_date, CONVERT(birth_date, DATETIME) AS datetime_bd
FROM bakery.customers;