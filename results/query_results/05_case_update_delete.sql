-- CASE және деректерді басқару

-- 5.1: Тауарларды бағасына қарай 'Арзан', 'Орташа', 'Қымбат' сегменттеріне бөлу
SELECT product_name, price,
CASE
    WHEN price < 100000 THEN 'Арзан'
    WHEN price < 400000 THEN 'Орташа'
    ELSE 'Қымбат'
END AS segment
FROM products;

-- 5.2: Тапсырыс статусын қазақша мәртебеге ауыстырып шығару
SELECT order_id, status,
CASE
    WHEN status = 'Delivered' THEN 'Жеткізілді'
    WHEN status = 'Shipped' THEN 'Жолда'
    WHEN status = 'Processing' THEN 'Өңделуде'
    ELSE 'Бас тартылды'
END AS status_kz
FROM orders;

-- 5.3: Қызметкерлердің жалақысына қарай бонус есептеу (350 000 және одан жоғары болса 10%, әйтпесе 5%)
SELECT first_name, salary,
CASE
    WHEN salary >= 350000 THEN salary * 0.1
    ELSE salary * 0.05
END AS bonus
FROM employees;

-- 5.4: Тапсырыс сомасына қарай бонус ұпайын беру (500 000 және одан жоғары болса 5000, әйтпесе 1000)
SELECT order_id, total_amount,
CASE
    WHEN total_amount >= 500000 THEN 5000
    ELSE 1000
END AS bonus_points
FROM orders;

-- 6.1: ID-і 2 болатын жеңілдіктің пайызын 12.00-ге өзгерту (UPDATE)
UPDATE discounts
SET discount_percent = 12.00
WHERE discount_id = 2;

-- 6.2: ID-і 1 болатын қызметкердің жалақысын 20 000-ға арттыру (UPDATE)
UPDATE employees
SET salary = salary + 20000
WHERE employee_id = 1;

-- 6.3: ID-і 2 болатын қайтарымға тиесілі жазбаларды жою (DELETE)
DELETE FROM return_items
WHERE return_id = 2;

DELETE FROM returns
WHERE return_id = 2;

-- 6.4: customers кестесіне bonus бағанын қосу (ALTER TABLE)
ALTER TABLE customers
ADD COLUMN bonus INTEGER DEFAULT 0;

-- 6.5: products кестесіне is_new бағанын қосу (ALTER TABLE)
ALTER TABLE products
ADD COLUMN is_new BOOLEAN DEFAULT TRUE;

-- 6.6: Уақытша test_tbl кестесін құрып, кейін DROP TABLE арқылы жою
CREATE TABLE test_tbl (
    id SERIAL PRIMARY KEY
);

DROP TABLE test_tbl;
