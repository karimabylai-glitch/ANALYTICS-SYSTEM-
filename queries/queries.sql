-- 1 тапсырма: Сүзу және шығару (кемінде 8 сұраныс; 2-уі көп шартты сүзу)

-- 1.1: Бағасы 200 000 мен 600 000 аралығындағы тауарлардың атын және бағасын бағасының кему ретімен шығару
select product_name, price
from products
where price between 200000 and 600000
order by price desc

-- 1.2: Клиенттер орналасқан қалалардың бірегей ID-лерін шығару
select distinct city_id
FROM customers

-- 1.3: Статусы 'Delivered' немесе 'Shipped' болатын тапсырыстардың ID-ін және статусын шығару
select order_id, status
from orders
where status in ('Delivered', 'Shipped')

-- 1.4: Атауында 'Samsung' сөзі бар тауарларды табу
select product_name
from products
where product_name like '%Samsung%'

-- 1.5 (көп шартты сүзу): 1-ші филиалдағы, статусы 'Delivered' және сомасы 100 000-нан жоғары тапсырыстарды шығару
select order_id, branch_id, status, total_amount
from orders
where branch_id = 1 and status = 'Delivered' and total_amount > 100000

-- 1.6 (көп шартты сүзу): 1-ші немесе 2-ші санаттағы, бағасы 300 000-нан кем емес тауарларды шығару
select product_name, category_id, price
from products
where (category_id = 1 or category_id = 2) and not price < 300000

-- 1.7: Ең жоғары жалақы алатын 3 қызметкердің аты-жөнін және жалақысын шығару
select first_name, last_name, salary
from employees
order by salary desc
limit 3

-- 1.8: Статусы 'Refunded' емес төлемдердің ID-ін, сомасын және статусын шығару
SELECT payment_id, amount, status
FROM payments
WHERE status <> 'Refunded';


-- 2 тапсырма: Агрегаттау (кемінде 5 аналитикалық сұраныс)

-- 2.1: Тапсырыстардың жалпы санын есептеу
SELECT COUNT(*)
FROM orders;

-- 2.2: Барлық тапсырыстың жалпы сомасын есептеу
SELECT SUM(total_amount)
FROM orders;

-- 2.3: Тауарлардың орташа бағасын есептеу
SELECT AVG(price)
FROM products;

-- 2.4: Қызметкерлердің ең төменгі жалақысын табу
SELECT MIN(salary)
FROM employees;

-- 2.5: Тауарлардың ең жоғары бағасын табу
SELECT MAX(price)
FROM products;


-- 3 тапсырма: Топтау және сүзу (кемінде 5 GROUP BY және 5 HAVING сұранысы; WHERE + HAVING бірге)

-- 3.1: Әр филиалдың жалпы шығынын есептеп, 200 000-нан асатын филиалдарды шығару
SELECT branch_id, SUM(amount)
FROM expenses
GROUP BY branch_id
HAVING SUM(amount) > 200000;

-- 3.2: Статусы 'Paid' төлемдерді төлем әдісі бойынша топтап, жалпы сомасы 300 000-нан асатын әдістерді шығару
SELECT payment_method, SUM(amount)
FROM payments
WHERE status = 'Paid'
GROUP BY payment_method
HAVING SUM(amount) > 300000;

-- 3.3: Бағасы 50 000-нан жоғары тауарларды санат бойынша топтап, орташа бағасы 200 000-нан асатын санаттарды шығару
SELECT category_id, AVG(price)
FROM products
WHERE price > 50000
GROUP BY category_id
HAVING AVG(price) > 200000;

-- 3.4: Статусы 'Cancelled' емес тапсырыстарды клиент бойынша топтап, жалпы сомасы 150 000-нан асатын клиенттерді шығару
SELECT customer_id, SUM(total_amount)
FROM orders
WHERE status <> 'Cancelled'
GROUP BY customer_id
HAVING SUM(total_amount) > 150000;

-- 3.5: Кіріс ('IN') қойма қозғалыстарын қойма бойынша топтап, жалпы саны 10-нан асатын қоймаларды шығару
SELECT warehouse_id, SUM(quantity)
FROM stock_movements
WHERE movement_type = 'IN'
GROUP BY warehouse_id
HAVING SUM(quantity) > 10;

-- 3.6: Жалақысы 300 000-нан жоғары қызметкерлерді бөлім бойынша топтап, саны кемінде 1 болатын бөлімдерді шығару
SELECT department_id, COUNT(*)
FROM employees
WHERE salary > 300000
GROUP BY department_id
HAVING COUNT(*) >= 1;


-- 4 тапсырма: Реляциялық JOIN (кемінде 8 JOIN сұранысы; кемінде 2-уі 3+ кестені біріктіру)

-- 4.1 (3+ кесте): Тапсырыс ID-ін, клиенттің атын және филиал атауын біріктіріп шығару
SELECT orders.order_id, customers.first_name, branches.branch_name
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id
INNER JOIN branches ON orders.branch_id = branches.branch_id;

-- 4.2 (3+ кесте): Тауар атауын, санат атауын және бренд атауын біріктіріп шығару
SELECT products.product_name, categories.category_name, brands.brand_name
FROM products
INNER JOIN categories ON products.category_id = categories.category_id
INNER JOIN brands ON products.brand_id = brands.brand_id;

-- 4.3: Барлық клиентті және олардың тапсырыстарын LEFT JOIN арқылы шығару
SELECT customers.first_name, orders.order_id
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id;

-- 4.4: Барлық тауарды және оларға қойылған бағаларды LEFT JOIN арқылы шығару
SELECT products.product_name, reviews.rating
FROM products
LEFT JOIN reviews ON products.product_id = reviews.product_id;

-- 4.5: Қоймалар мен қойма қалдықтарын RIGHT JOIN арқылы біріктіріп шығару
SELECT warehouses.warehouse_name, warehouse_stock.quantity
FROM warehouse_stock
RIGHT JOIN warehouses ON warehouse_stock.warehouse_id = warehouses.warehouse_id;

-- 4.6: Тапсырыстар мен төлем сомаларын RIGHT JOIN арқылы біріктіріп шығару
SELECT orders.order_id, payments.amount
FROM payments
RIGHT JOIN orders ON payments.order_id = orders.order_id;

-- 4.7: Қалалар мен филиалдарды FULL OUTER JOIN арқылы толық біріктіріп шығару
SELECT cities.city_name, branches.branch_name
FROM cities
FULL OUTER JOIN branches ON cities.city_id = branches.city_id;

-- 4.8: Қала атаулары мен бренд атауларын UNION арқылы бір тізімге біріктіру
SELECT city_name AS name FROM cities
UNION
SELECT brand_name AS name FROM brands;


-- 5 тапсырма: Шартты логика (кемінде 4 CASE сұранысы: сегменттеу, статус, бонус)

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


-- 6 тапсырма: Деректерді басқару (кемінде 2 UPDATE, 1 DELETE, 2 ALTER, 1 DROP операторы)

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
