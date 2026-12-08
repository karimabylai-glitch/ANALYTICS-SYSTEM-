-- Сүзу

-- 1.1: Бағасы 200 000 мен 600 000 аралығындағы тауарлардың атын және бағасын бағасының кему ретімен шығару
select product_name, price
from products
where price between 200000 and 600000
order by price desc;

-- 1.3: Статусы 'Delivered' немесе 'Shipped' болатын тапсырыстардың ID-ін және статусын шығару
select order_id, status
from orders
where status in ('Delivered', 'Shipped');

-- 1.4: Атауында 'Samsung' сөзі бар тауарларды табу
select product_name
from products
where product_name like '%Samsung%';

-- 1.5 (көп шартты сүзу): 1-ші филиалдағы, статусы 'Delivered' және сомасы 100 000-нан жоғары тапсырыстарды шығару
select order_id, branch_id, status, total_amount
from orders
where branch_id = 1 and status = 'Delivered' and total_amount > 100000;

-- 1.6 (көп шартты сүзу): 1-ші немесе 2-ші санаттағы, бағасы 300 000-нан кем емес тауарларды шығару
select product_name, category_id, price
from products
where (category_id = 1 or category_id = 2) and not price < 300000;

-- 1.8: Статусы 'Refunded' емес төлемдердің ID-ін, сомасын және статусын шығару
SELECT payment_id, amount, status
FROM payments
WHERE status <> 'Refunded';
