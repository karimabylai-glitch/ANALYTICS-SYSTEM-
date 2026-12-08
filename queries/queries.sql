-- 1.1: бағасы 200 000 мен 600 000 аралығындағы тауарлар (кему ретімен)
select product_name, price
from products
where price between 200000 and 600000
order by price desc;

-- 1.2: клиенттер тұратын қалалардың бірегей id-лері
select distinct city_id
from customers;

-- 1.3: статусы 'delivered' немесе 'shipped' тапсырыстар
select order_id, status
from orders
where status in ('delivered', 'shipped');

-- 1.4: атауында 'samsung' бар тауарлар
select product_name
from products
where product_name like '%samsung%';

-- 1.5 (көп шартты): 1-филиалдағы, 'delivered' статусты және сомасы 100 000-нан жоғары тапсырыстар
select order_id, total_amount
from orders
where branch_id = 1 and status = 'delivered' and total_amount > 100000;

-- 1.6 (көп шартты): 1- немесе 2-санаттағы, бағасы 300 000 және одан жоғары тауарлар
select product_name, category_id, price
from products
where category_id in (1, 2) and price >= 300000;

-- 1.7: ең жоғары жалақы алатын 3 қызметкер
select first_name, last_name, salary
from employees
order by salary desc
limit 3;

-- 1.8: статусы 'refunded' емес төлемдер
select payment_id, amount, status
from payments
where status <> 'refunded';


-- 2.1: тапсырыстар саны
select count(*) from orders;

-- 2.2: тапсырыстардың жалпы сомасы
select sum(total_amount) from orders;

-- 2.3: тауарлардың орташа бағасы
select avg(price) from products;

-- 2.4: ең төменгі жалақы
select min(salary) from employees;

-- 2.5: ең жоғары тауар бағасы
select max(price) from products;

-- 3.1: шығыны 200 000-нан асатын филиалдар
select branch_id, sum(amount)
from expenses
group by branch_id
having sum(amount) > 200000;

-- 3.2: 'paid' төлемдерді әдіс бойынша топтау (сомасы 300 000-нан асатындар)
select payment_method, sum(amount)
from payments
where status = 'paid'
group by payment_method
having sum(amount) > 300000;

-- 3.3: бағасы 50 000-нан жоғары тауарларды санат бойынша топтау (орташа бағасы > 200 000)
select category_id, avg(price)
from products
where price > 50000
group by category_id
having avg(price) > 200000;

-- 3.4: 'cancelled' емес тапсырыстарды клиент бойынша топтау (сомасы > 150 000)
select customer_id, sum(total_amount)
from orders
where status <> 'cancelled'
group by customer_id
having sum(total_amount) > 150000;

-- 3.5: 'in' қойма қозғалыстарын қойма бойынша топтау (саны > 10)
select warehouse_id, sum(quantity)
from stock_movements
where movement_type = 'in'
group by warehouse_id
having sum(quantity) > 10;

-- 3.6: жалақысы 300 000-нан жоғары қызметкерлерді бөлім бойынша топтау (кемінде 1 адам)
select department_id, count(*)
from employees
where salary > 300000
group by department_id
having count(*) >= 1;


-- 4.1 (3 кесте): тапсырыс id-і, клиент аты және филиал атауы
select o.order_id, c.first_name, b.branch_name
from orders o
join customers c on o.customer_id = c.customer_id
join branches b on o.branch_id = b.branch_id;

-- 4.2 (3 кесте): тауар, санат және бренд атаулары
select p.product_name, c.category_name, b.brand_name
from products p
join categories c on p.category_id = c.category_id
join brands b on p.brand_id = b.brand_id;

-- 4.3: барлық клиент және олардың тапсырыстары
select c.first_name, o.order_id
from customers c
left join orders o on c.customer_id = o.customer_id;

-- 4.4: барлық тауар және олардың бағалары
select p.product_name, r.rating
from products p
left join reviews r on p.product_id = r.product_id;

-- 4.5: барлық қойма және қойма қалдықтары
select w.warehouse_name, ws.quantity
from warehouse_stock ws
right join warehouses w on ws.warehouse_id = w.warehouse_id;

-- 4.6: барлық тапсырыс және төлем сомалары
select o.order_id, p.amount
from payments p
right join orders o on p.order_id = o.order_id;

-- 4.7: қалалар мен филиалдарды толық біріктіру
select c.city_name, b.branch_name
from cities c
full outer join branches b on c.city_id = b.city_id;

-- 4.8: қала және бренд атауларын бір тізімге біріктіру
select city_name as name from cities
union
select brand_name as name from brands;


-- 5.1: тауарды бағасына қарай сегменттеу
select product_name, price,
case
  when price < 100000 then 'арзан'
  when price < 400000 then 'орташа'
  else 'қымбат'
end as segment
from products;

-- 5.2: статусты қазақшаға аудару
select order_id, status,
case status
  when 'delivered' then 'жеткізілді'
  when 'shipped' then 'жолда'
  when 'processing' then 'өңделуде'
  else 'бас тартылды'
end as status_kz
from orders;

-- 5.3: жалақыға қарай бонус есептеу
select first_name, salary,
case
  when salary >= 350000 then salary * 0.10
  else salary * 0.05
end as bonus
from employees;

-- 5.4: тапсырыс сомасына қарай бонус ұпайы
select order_id, total_amount,
case
  when total_amount >= 500000 then 5000
  else 1000
end as bonus_points
from orders;


-- 6.1: id=2 жеңілдікті 12.00 пайызға өзгерту
update discounts
set discount_percent = 12.00
where discount_id = 2;

-- 6.2: id=1 қызметкердің жалақысын 20 000-ға өсіру
update employees
set salary = salary + 20000
where employee_id = 1;

-- 6.3: id=2 қайтарымға қатысты жазбаларды жою
delete from return_items where return_id = 2;
delete from returns where return_id = 2;

-- 6.4: customers кестесіне bonus бағанын қосу
alter table customers add column bonus int default 0;

-- 6.5: products кестесіне is_new бағанын қосу
alter table products add column is_new boolean default true;

-- 6.6: уақытша кесте құру және жою
create table test_tbl (id serial primary key);
drop table test_tbl;