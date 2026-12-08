# Database Documentation — Case 25: Multi-Branch Retail Analytics System

Схема: `public` (немесе `retail`) · СУБД: PostgreSQL 14+ · Кесте саны: 25

## Байланыстар (қысқаша)

```
cities 1──* branches 1──* departments 1──* employees 1──* employee_shifts
branches 1──* warehouses 1──* warehouse_stock *──1 products
warehouses 1──* stock_movements *──1 products
suppliers 1──* purchase_orders 1──* purchase_order_items *──1 products
categories 1──* products *──1 brands
customers 1──* customer_addresses
customers 1──* orders 1──* order_items *──1 products
orders 1──* payments
orders 1──* deliveries
orders 1──* returns 1──* return_items *──1 products
discounts 1──* orders
customers 1──* reviews *──1 products
branches 1──* expenses
```

## Кестелер

### 1. Ұйымдық құрылым және қызметкерлер

#### cities
| Баған | Түрі | Шектеу |
|---|---|---|
| city_id | SERIAL | PK |
| city_name | VARCHAR(100) | NOT NULL, UNIQUE |
| region | VARCHAR(100) | |

#### branches
| Баған | Түрі | Шектеу |
|---|---|---|
| branch_id | SERIAL | PK |
| branch_name | VARCHAR(120) | NOT NULL, UNIQUE |
| city_id | INTEGER | NOT NULL, FK → cities |
| address | VARCHAR(200) | NOT NULL |
| opened_at | DATE | |

#### departments
| Баған | Түрі | Шектеу |
|---|---|---|
| department_id | SERIAL | PK |
| branch_id | INTEGER | NOT NULL, FK → branches (ON DELETE CASCADE) |
| department_name | VARCHAR(100) | NOT NULL |

#### employees
| Баған | Түрі | Шектеу |
|---|---|---|
| employee_id | SERIAL | PK |
| department_id | INTEGER | NOT NULL, FK → departments |
| first_name, last_name | VARCHAR(100) | NOT NULL |
| position | VARCHAR(100) | NOT NULL |
| email | VARCHAR(150) | UNIQUE |
| phone | VARCHAR(30) | UNIQUE |
| hired_at | DATE | NOT NULL |
| salary | NUMERIC(12,2) | CHECK ≥ 0 |

#### employee_shifts
| Баған | Түрі | Шектеу |
|---|---|---|
| shift_id | SERIAL | PK |
| employee_id | INTEGER | NOT NULL, FK → employees (ON DELETE CASCADE) |
| branch_id | INTEGER | NOT NULL, FK → branches |
| shift_date | DATE | NOT NULL |
| start_time, end_time | TIME | CHECK end_time > start_time |

---

### 2. Каталог және жеткізушілер

#### categories
| Баған | Түрі | Шектеу |
|---|---|---|
| category_id | SERIAL | PK |
| category_name | VARCHAR(100) | NOT NULL, UNIQUE |

#### brands
| Баған | Түрі | Шектеу |
|---|---|---|
| brand_id | SERIAL | PK |
| brand_name | VARCHAR(100) | NOT NULL, UNIQUE |
| country | VARCHAR(100) | |

#### suppliers
| Баған | Түрі | Шектеу |
|---|---|---|
| supplier_id | SERIAL | PK |
| supplier_name | VARCHAR(120) | NOT NULL, UNIQUE |
| country | VARCHAR(100) | |
| phone | VARCHAR(30) | |
| email | VARCHAR(150) | UNIQUE |

#### products
| Баған | Түрі | Шектеу |
|---|---|---|
| product_id | SERIAL | PK |
| product_name | VARCHAR(150) | NOT NULL |
| category_id | INTEGER | NOT NULL, FK → categories |
| brand_id | INTEGER | NOT NULL, FK → brands |
| supplier_id | INTEGER | NOT NULL, FK → suppliers |
| cost_price | NUMERIC(12,2) | NOT NULL, CHECK ≥ 0 |
| retail_price | NUMERIC(12,2) | NOT NULL, CHECK ≥ cost_price |

---

### 3. Сатып алу және қойма логистикасы

#### purchase_orders
| Баған | Түрі | Шектеу |
|---|---|---|
| purchase_order_id | SERIAL | PK |
| supplier_id | INTEGER | NOT NULL, FK → suppliers |
| branch_id | INTEGER | NOT NULL, FK → branches |
| order_date | DATE | NOT NULL |
| status | VARCHAR(30) | CHECK Draft / Ordered / Received / Cancelled |
| total_cost | NUMERIC(12,2) | CHECK ≥ 0 |

#### purchase_order_items
| Баған | Түрі | Шектеу |
|---|---|---|
| po_item_id | SERIAL | PK |
| purchase_order_id | INTEGER | NOT NULL, FK → purchase_orders (ON DELETE CASCADE) |
| product_id | INTEGER | NOT NULL, FK → products |
| quantity | INTEGER | NOT NULL, CHECK > 0 |
| unit_cost | NUMERIC(12,2) | NOT NULL, CHECK ≥ 0 |

#### warehouses
| Баған | Түрі | Шектеу |
|---|---|---|
| warehouse_id | SERIAL | PK |
| branch_id | INTEGER | NOT NULL, FK → branches (ON DELETE CASCADE) |
| warehouse_name | VARCHAR(120) | NOT NULL |
| capacity | INTEGER | CHECK > 0 |

#### warehouse_stock
| Баған | Түрі | Шектеу |
|---|---|---|
| stock_id | SERIAL | PK |
| warehouse_id | INTEGER | NOT NULL, FK → warehouses (ON DELETE CASCADE) |
| product_id | INTEGER | NOT NULL, FK → products |
| quantity | INTEGER | NOT NULL, CHECK ≥ 0 |
| | | UNIQUE (warehouse_id, product_id) |

#### stock_movements
| Баған | Түрі | Шектеу |
|---|---|---|
| movement_id | SERIAL | PK |
| product_id | INTEGER | NOT NULL, FK → products |
| from_warehouse_id | INTEGER | FK → warehouses (NULL, егер жаңа түсім болса) |
| to_warehouse_id | INTEGER | FK → warehouses (NULL, егер есептен шығару болса) |
| quantity | INTEGER | NOT NULL, CHECK > 0 |
| movement_type | VARCHAR(30) | CHECK Inbound / Transfer / Outbound / Adjustment |
| moved_at | TIMESTAMP | NOT NULL |

---

### 4. Клиенттер және бөлшек сатылым

#### customers
| Баған | Түрі | Шектеу |
|---|---|---|
| customer_id | SERIAL | PK |
| first_name, last_name | VARCHAR(100) | NOT NULL |
| email | VARCHAR(150) | UNIQUE |
| phone | VARCHAR(30) | UNIQUE |
| registration_date | DATE | NOT NULL |

#### customer_addresses
| Баған | Түрі | Шектеу |
|---|---|---|
| address_id | SERIAL | PK |
| customer_id | INTEGER | NOT NULL, FK → customers (ON DELETE CASCADE) |
| city_id | INTEGER | NOT NULL, FK → cities |
| street_address | VARCHAR(200) | NOT NULL |
| is_default | BOOLEAN | default FALSE |

#### discounts
| Баған | Түрі | Шектеу |
|---|---|---|
| discount_id | SERIAL | PK |
| promo_code | VARCHAR(40) | UNIQUE |
| discount_percent | NUMERIC(5,2) | CHECK 1–90 |
| start_date, end_date | DATE | CHECK end_date ≥ start_date |

#### orders
| Баған | Түрі | Шектеу |
|---|---|---|
| order_id | SERIAL | PK |
| customer_id | INTEGER | NOT NULL, FK → customers |
| branch_id | INTEGER | NOT NULL, FK → branches |
| employee_id | INTEGER | FK → employees (сатушы-кеңесші) |
| discount_id | INTEGER | FK → discounts (NULL болуы мүмкін) |
| order_date | TIMESTAMP | NOT NULL |
| status | VARCHAR(30) | CHECK Processing / Shipped / Delivered / Cancelled |
| total_amount | NUMERIC(12,2) | CHECK ≥ 0 |

#### order_items
| Баған | Түрі | Шектеу |
|---|---|---|
| order_item_id | SERIAL | PK |
| order_id | INTEGER | NOT NULL, FK → orders (ON DELETE CASCADE) |
| product_id | INTEGER | NOT NULL, FK → products |
| quantity | INTEGER | NOT NULL, CHECK > 0 |
| unit_price | NUMERIC(12,2) | NOT NULL, CHECK ≥ 0 |

---

### 5. Төлем, жеткізу, қайтарым, пікірлер және шығындар

#### payments
| Баған | Түрі | Шектеу |
|---|---|---|
| payment_id | SERIAL | PK |
| order_id | INTEGER | NOT NULL, FK → orders (ON DELETE CASCADE) |
| payment_date | TIMESTAMP | NOT NULL |
| payment_method | VARCHAR(40) | CHECK Card / Kaspi / Cash / Transfer |
| amount | NUMERIC(12,2) | NOT NULL, CHECK ≥ 0 |
| status | VARCHAR(30) | CHECK Paid / Pending / Refunded / Failed |

#### deliveries
| Баған | Түрі | Шектеу |
|---|---|---|
| delivery_id | SERIAL | PK |
| order_id | INTEGER | NOT NULL, FK → orders (ON DELETE CASCADE) |
| address_id | INTEGER | NOT NULL, FK → customer_addresses |
| delivery_date | DATE | |
| delivery_status | VARCHAR(30) | CHECK Preparing / Shipped / Delivered / Cancelled |

#### returns
| Баған | Түрі | Шектеу |
|---|---|---|
| return_id | SERIAL | PK |
| order_id | INTEGER | NOT NULL, FK → orders |
| branch_id | INTEGER | NOT NULL, FK → branches |
| return_date | DATE | NOT NULL |
| reason | TEXT | |
| refund_amount | NUMERIC(12,2) | CHECK ≥ 0 |

#### return_items
| Баған | Түрі | Шектеу |
|---|---|---|
| return_item_id | SERIAL | PK |
| return_id | INTEGER | NOT NULL, FK → returns (ON DELETE CASCADE) |
| product_id | INTEGER | NOT NULL, FK → products |
| quantity | INTEGER | NOT NULL, CHECK > 0 |

#### reviews
| Баған | Түрі | Шектеу |
|---|---|---|
| review_id | SERIAL | PK |
| customer_id | INTEGER | NOT NULL, FK → customers |
| product_id | INTEGER | NOT NULL, FK → products (ON DELETE CASCADE) |
| rating | INTEGER | CHECK 1–5 |
| comment | TEXT | |
| review_date | DATE | NOT NULL |
| | | UNIQUE (customer_id, product_id) |

#### expenses
| Баған | Түрі | Шектеу |
|---|---|---|
| expense_id | SERIAL | PK |
| branch_id | INTEGER | NOT NULL, FK → branches |
| expense_category | VARCHAR(80) | NOT NULL (Rent, Utilities, Logistics, Marketing, Payroll) |
| amount | NUMERIC(12,2) | NOT NULL, CHECK > 0 |
| expense_date | DATE | NOT NULL |
| description | TEXT | |

## Индекстер
`branches(city_id)`, `departments(branch_id)`, `employees(department_id)`, `employee_shifts(employee_id, shift_date)`,
`products(category_id)`, `products(brand_id)`, `products(supplier_id)`,
`warehouse_stock(warehouse_id, product_id)`, `stock_movements(product_id, moved_at)`,
`orders(customer_id)`, `orders(branch_id)`, `orders(employee_id)`, `orders(order_date)`,
`order_items(order_id)`, `order_items(product_id)`, `payments(order_id)`, `deliveries(order_id)`,
`returns(order_id, branch_id)`, `expenses(branch_id, expense_date)`.

## Дизайн шешімдері
- **Нормализация (3NF):** қалалар, филиалдар, бөлімдер, санаттар және брендтер жеке анықтамалық кестелерге шығарылған; көп-көпке (`M:N`) қатынастар `order_items`, `purchase_order_items`, `return_items` және `warehouse_stock` арқылы шешілген.
- **Филиалдар арасындағы логистика:** әр филиалдың қоймасы (`warehouses`), нақты қалдығы (`warehouse_stock`) және филиаларалық ауыстыру журналы (`stock_movements`) бөлек жүргізіледі.
- **P&L және рентабельділік есебі:** тауардың өзіндік құны (`cost_price`) мен сату бағасы (`retail_price`), сондай-ақ филиалдардың операциялық шығындары (`expenses`) мен тауар қайтарымдары (`returns`) бір схемада сақталатындықтан, әр филиал бойынша таза табыс пен рентабельділікті есептеуге болады.
- **Тарихи дәлдік:** `order_items.unit_price`, `purchase_order_items.unit_cost` және `payments.amount` операция жасалған сәттегі бағаларды бекітеді.
````[cite: 19]

Егер осы **Case 25** жобасына арналған `01_create_tables.sql` немесе `03_constraints.sql` SQL скрипттерін де жасау керек болса, айта бер.