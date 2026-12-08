-- JOIN және UNION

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
