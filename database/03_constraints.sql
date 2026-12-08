-- ============================================================
-- RETAIL / ELECTRONICS STORE DATABASE
-- 03_constraints.sql — UNIQUE, FOREIGN KEY, CHECK, INDEX
-- (деректер енгізілгеннен кейін қолданылады)
-- ============================================================

-- Ескерту: Егер Foreign Key-лер 01_create_tables.sql ішінде бар болса,
-- алдымен оларды қайта жасау үшін төмендегі DROP CONSTRAINT жолдарын
-- қолдануға болады (немесе тек жаңа constraint-терді қосуға болады).

-- ---------- UNIQUE ----------
ALTER TABLE categories
    ADD CONSTRAINT uq_categories_name UNIQUE (category_name);

ALTER TABLE suppliers
    ADD CONSTRAINT uq_suppliers_name UNIQUE (supplier_name);

ALTER TABLE customers
    ADD CONSTRAINT uq_customers_email UNIQUE (email);

ALTER TABLE customers
    ADD CONSTRAINT uq_customers_phone UNIQUE (phone);

ALTER TABLE reviews
    ADD CONSTRAINT uq_reviews_customer_product UNIQUE (customer_id, product_id);


-- ---------- FOREIGN KEYS (каскадтық ережелермен нақтылау) ----------
ALTER TABLE products
    DROP CONSTRAINT IF EXISTS fk_product_category,
    ADD CONSTRAINT fk_product_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id);

ALTER TABLE products
    DROP CONSTRAINT IF EXISTS fk_product_supplier,
    ADD CONSTRAINT fk_product_supplier
        FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);

ALTER TABLE orders
    DROP CONSTRAINT IF EXISTS fk_order_customer,
    ADD CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

ALTER TABLE order_items
    DROP CONSTRAINT IF EXISTS fk_order_item_order,
    ADD CONSTRAINT fk_order_item_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE;

ALTER TABLE order_items
    DROP CONSTRAINT IF EXISTS fk_order_item_product,
    ADD CONSTRAINT fk_order_item_product
        FOREIGN KEY (product_id) REFERENCES products(product_id);

ALTER TABLE payments
    DROP CONSTRAINT IF EXISTS fk_payment_order,
    ADD CONSTRAINT fk_payment_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE;

ALTER TABLE deliveries
    DROP CONSTRAINT IF EXISTS fk_delivery_order,
    ADD CONSTRAINT fk_delivery_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE;

ALTER TABLE reviews
    DROP CONSTRAINT IF EXISTS fk_review_customer,
    ADD CONSTRAINT fk_review_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

ALTER TABLE reviews
    DROP CONSTRAINT IF EXISTS fk_review_product,
    ADD CONSTRAINT fk_review_product
        FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;


-- ---------- CHECK ----------
ALTER TABLE products
    ADD CONSTRAINT ck_products_price CHECK (price >= 0);

ALTER TABLE products
    ADD CONSTRAINT ck_products_stock CHECK (stock_quantity >= 0);

ALTER TABLE products
    ADD CONSTRAINT ck_products_rating CHECK (rating IS NULL OR (rating >= 0 AND rating <= 5));

ALTER TABLE orders
    ADD CONSTRAINT ck_orders_total_amount CHECK (total_amount IS NULL OR total_amount >= 0);

ALTER TABLE orders
    ADD CONSTRAINT ck_orders_status CHECK (
        status IN ('Processing', 'Shipped', 'Delivered', 'Cancelled')
    );

ALTER TABLE order_items
    ADD CONSTRAINT ck_order_items_quantity CHECK (quantity > 0);

ALTER TABLE order_items
    ADD CONSTRAINT ck_order_items_price CHECK (price >= 0);

ALTER TABLE payments
    ADD CONSTRAINT ck_payments_amount CHECK (amount IS NULL OR amount >= 0);

ALTER TABLE payments
    ADD CONSTRAINT ck_payments_method CHECK (
        payment_method IN ('Card', 'Kaspi', 'Cash', 'PayPal')
    );

ALTER TABLE payments
    ADD CONSTRAINT ck_payments_status CHECK (
        status IN ('Paid', 'Pending', 'Refunded', 'Failed')
    );

ALTER TABLE deliveries
    ADD CONSTRAINT ck_deliveries_status CHECK (
        delivery_status IN ('Preparing', 'Shipped', 'Delivered', 'Cancelled')
    );

ALTER TABLE deliveries
    ADD CONSTRAINT ck_deliveries_date CHECK (
        delivery_date IS NULL OR delivery_date >= '2020-01-01'
    );

ALTER TABLE reviews
    ADD CONSTRAINT ck_reviews_rating CHECK (rating BETWEEN 1 AND 5);


-- ---------- INDEXES (FK және жиі сұралатын бағандар бойынша) ----------
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category_id);
CREATE INDEX IF NOT EXISTS idx_products_supplier ON products(supplier_id);
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product ON order_items(product_id);
CREATE INDEX IF NOT EXISTS idx_payments_order ON payments(order_id);
CREATE INDEX IF NOT EXISTS idx_deliveries_order ON deliveries(order_id);
CREATE INDEX IF NOT EXISTS idx_reviews_customer ON reviews(customer_id);
CREATE INDEX IF NOT EXISTS idx_reviews_product ON reviews(product_id);
CREATE INDEX IF NOT EXISTS idx_orders_order_date ON orders(order_date);
CREATE INDEX IF NOT EXISTS idx_payments_payment_date ON payments(payment_date);
```[cite: 3, 4]

### Қосымша кеңестер:
* **`02_insert_data.sql` деректерін тексеру:** `order_id = 4` тауарларының сомасы `25000 + 60000 + 45000 + 55000 + 400000 = 585000`, ал `orders` кестесінде сол тапсырыстың `total_amount` мәні `235000` болып тұр[cite: 4]. Тапсырыс сомасы мен чек сомасы бірдей болсын десең, `02_insert_data.sql` ішіндегі осы мәнге көз қырыңды салып қой.
* **Схема (`SCHEMA`):** Егер жобаңда бөлек схема (мысалы, `retail` немесе `store`) қолдансаң, файлдың басына `SET search_path TO <схема_аты>;` қосуға болады[cite: 3].

Келесі қадам ретінде `queries` папкасына арналған сұраныстарды немесе `README.md` құжатын жасауға көмектесейін бе?