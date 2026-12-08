-- Агрегаттау және топтау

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
