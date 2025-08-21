# Логистическая система для управления доставками

Разработка базы данных для управления логистикой и доставками товаров, включая маршрутизацию, 
отслеживание грузов, управление автопарком и аналитикой эффективности доставки.

[ER-диаграмма системы](https://github.com/elisad5791/otus-sql-project/blob/main/main_schema.png)

#### Разворачивание  проекта через PgAdmin:

1. склонировать проект через git clone
2. создать в PgAdmin базу logistics
3. открыть в PgAdmin psql и выполнить команды
```
\cd C:/директория проекта
\i deploy_all.sql
```

#### Файлы и директории проекта проекта
- efficiency - Подсистема анализа эффективности доставок
- objects - Подсистема объектов
- orders - Подсистема заказов
- products - Подсистема транспорта
- shipments - Подсистема доставок
- transport - Подсистема транспорта
- delpoy_all.sql - файл для разворачивания БД
- indexes.sql - индексы
- main_schema.png - ER-диаграмма
- monitoring.sql - скрипты для мониторинга
- optimization.md - результаты оптимизации
- users.sql - роли и пользователи

### Подсистема объектов

#### Представления
customers_with_addresses - список всех клиентов с адресами  
warehouses_with_addresses - список всех складов с адресами  
warehouse_occupancies - загруженность складов  
customer_cities - количество клиентов по городам

#### Функции
get_closest_warehouse_for_point - ближайший склад к точке  
get_closest_warehouse_for_client - ближайший склад к клиенту

#### Процедуры
add_new_client - добавление нового клиента  
add_new_warehouse - добавление нового склада

#### Триггеры
warehouse_occupancy_trigger - сообщение о высокой загруженности склада

### Подсистема транспорта

#### Представления
available_drivers - доступные водители  
available_vehicles - доступные транспортные средства

#### Функции
get_type_vehicles - транстпортные средства конкретного типа  
get_volume_vehicles - транспортные средства, подходящие для конкретного объема  
get_weight_vehicles - транспортные средства, подходящие для конкретного веса

#### Процедуры
add_new_driver - добавить водителя  
add_new_vehicle - добавить транспортное средство

#### Триггеры
vehicle_kg_m3_trigger - проверка соответствия транспортного средства типу при добавлении

### Подсистема товаров

#### Представления
product_stocks - запасы товаров  
products_requiring_replenishment - товары, требующие пополнения

#### Функции
get_product_quantity - запасы конкретного товара на складах  
get_warehouse_stocks - полные запасы товаров на конкретном складе  
get_category_products - товары конкретной категории

#### Процедуры
add_new_category - добавить категорию  
add_new_product - добавить товар  
update_product_stock - обновление остатка товара  
move_product_between_warehouses - перемещение товара между складами

#### Триггеры
product_quantity_trigger - сообщение о малом количестве товара
product_quantity_trigger2 - сообщение о том, что на складе закончился товар

### Подсистема заказов

#### Представления
waiting_orders - заказы в статусе ожидания  
waiting_high_priority_orders - заказы с высоким приоритетом в статусе ожидания

#### Функции
get_warehouse_waiting_orders - заказы в статусе ожидания для конкретного склада  
get_order_items - состав конкретного заказа  
get_orders_for_period - все заказы за период времени

#### Процедуры
add_new_order - создать заказ  

#### Триггеры
order_products_trigger - провека количества заказа на складе при создании заказа

### Подсистема доставок

#### Представления
shipments_on_the_way - доставки в пути  
shipments_waiting - запланированные доставки  
shipment_descriptions - доставки с подробным описанием  

#### Функции
get_shipments_for_period - доставки за период  
get_shipment_route - маршрут конкретной доставки
get_shipment_tracking - трекинг конкретной доставки
get_shipment_orders - состав конкретной доставки

#### Процедуры
add_new_shipment - добавить доставку

#### Триггеры
shipment_vehicle_trigger - проверить транспортное средство при создании доставки  
shipment_driver_trigger - проверить водителя при создании доставки

### Подсистема анализа эффективности доставок

#### Представления
driver_rating - сравнение водителей по рейтингу  
shipment_rating - сравнение поездок по потреблению топлива и загруженности транспортного средства

#### Функции
get_ontime_shipment_count - процент вовремя выполненных доставок за период времени  
get_problem_shipments - самые проблемные доставки за период времени  
get_average_shipment_rating - средний рейтинг доставок за период времени  
get_deviate_shipments - топ-10 худших доставок за последний месяц по отклонению от запланированного километража

#### Процедуры
add_new_delivery_result - добавить результат доставки заказа  
add_new_shipment_result - добавить результат доставки (всей поездки)

## Оптимизация

Для оптимизации использованы индексы

[Результаты оптимизации](https://github.com/elisad5791/otus-sql-project/blob/main/optimization.md)

## Настройка безопасности

Создан пользователь logistics_admin с полными правами на базу logistics.

Созданы роли 
- с правами на просмотр всех данных, но запретом на изменения
- с правами только на просмотр представлений

Создано по одному пользователю для каждой роли
- logsitics_senior_manager (просмотр всех данных)
- logistics_junior_manager (просмотр представлений)

## Мониторинг
- расширение pg_state_statements
- Grafana + Prometheus + Postgres_exporter + стандартные дашборды
- Grafana + кастомный дашборд с прямыми запросами в БД

[Запросы для кастомного дашборда](https://github.com/elisad5791/otus-sql-project/blob/main/monitoring.sql)

