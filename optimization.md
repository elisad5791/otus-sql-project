# Оптимизация подсистем orders, shipments, efficiency с помощью индексов

### Индексы
CREATE INDEX orders_status_idx ON orders(status);  
CREATE INDEX orders_order_date_idx ON orders(order_date);  
CREATE INDEX orders_shipment_id_idx ON orders(shipment_id);


CREATE INDEX order_items_order_id_idx ON order_items(order_id);


CREATE INDEX shipments_departure_time_idx ON shipments(departure_time);  
CREATE INDEX shipments_status_idx ON shipments(status);


CREATE INDEX route_points_shipment_id_idx ON route_points(shipment_id);


CREATE INDEX trackings_shipment_id_idx ON trackings(shipment_id);


### Результаты оптимизации

| источник запроса | стоимость до | стоимость после | время до | время после | использованные индексы |
|------------------|--------------|-----------------|----------|-------------|------------------------|
| VIEW waiting_orders | 7605.03..7605.10 | 587.67..587.74 | 35 ms | 0.657 ms | orders_status_idx <br> order_items_order_id_idx|
| VIEW waiting_high_priority_orders | 7900.56..7900.59 | 221.43..221.45 | 34.344 ms | 0.297 ms | orders_status_idx <br> order_items_order_id_idx|
| FUNCTION get_warehouse_waiting_orders | 7891.92..7891.92 | 93.07..93.08 | 33.794 ms | 0.456 ms | orders_status_idx <br> order_items_order_id_idx |
| FUNCTION get_order_items | 3787.83..3790.44 | 29.17..29.18 | 13.739 ms |  0.297 ms | order_items_order_id_idx |
| FUNCTION get_orders_for_period | 7955.41..7956.57 | 5652.90..5654.05 | 33.683 ms | 24.271 ms | orders_order_date_idx |
| FUNCTION get_ontime_shipment_count | 269.74..269.75 | 139.58..139.59 | 1.758 ms | 0.599 ms | shipments_departure_time_idx |
| FUNCTION get_average_shipment_rating | 3553.19..3553.21 | 3445.95..3445.96 | 19.286 ms | 16.831 ms | shipments_departure_time_idx|
| VIEW shipments_on_the_way | 6381.51..6384.81 | 2431.30..2434.60 | 32.021 ms | 10.567 ms | order_items_order_id_idx <br> shipments_status_idx |
| VIEW shipments_waiting | 6401.97..6405.57 | 2477.29..2480.89 | 33.038 ms | 11.821 ms | order_items_order_id_idx <br> shipments_status_idx |
| FUNCTION get_shipments_for_period | 16350.56..16395.06 | 15446.83..15491.33 | 78.118 ms | 55.431 ms | shipments_departure_time_idx <br> order_items_order_id_idx |
| FUNCTION get_shipment_route | 1139.53..1139.54 | 79.55..79.57 | 4.171 ms | 0.134 ms | route_points_shipment_id_idx |
| FUNCTION get_shipment_tracking | 1986.17..1986.19 | 41.29..41.31 | 6.950 ms | 0.126 ms | trackings_shipment_id_idx |
| FUNCTION get_shipment_orders | 5736.34..5738.19 | 638.19..640.04 | 26.571 ms | 0.728 ms | order_items_order_id_idx <br> orders_shipment_id_idx |


### Пример плана выполнения запроса (последний запрос из таблицы)
```
GroupAggregate  (cost=638.19..640.04 rows=26 width=70) (actual time=0.538..0.615 rows=20 loops=1)"
  Group Key: o.order_id"
  ->  Sort  (cost=638.19..638.41 rows=87 width=174) (actual time=0.497..0.500 rows=61 loops=1)"
        Sort Key: o.order_id"
        Sort Method: quicksort  Memory: 35kB"
        ->  Hash Left Join  (cost=27.21..635.39 rows=87 width=174) (actual time=0.120..0.462 rows=61 loops=1)"
              Hash Cond: (p.category_id = c.category_id)"
              ->  Nested Loop Left Join  (cost=5.06..613.01 rows=87 width=60) (actual time=0.083..0.393 rows=61 loops=1)"
                    ->  Nested Loop Left Join  (cost=4.91..598.86 rows=87 width=34) (actual time=0.076..0.240 rows=61 loops=1)"
                          ->  Bitmap Heap Scan on orders o  (cost=4.49..97.04 rows=26 width=30) (actual time=0.063..0.077 rows=20 loops=1)"
                                Recheck Cond: (shipment_id = 10)"
                                Heap Blocks: exact=8"
                                ->  Bitmap Index Scan on orders_shipment_id_idx  (cost=0.00..4.49 rows=26 width=0) (actual time=0.055..0.055 rows=20 loops=1)"
                                      Index Cond: (shipment_id = 10)"
                          ->  Index Scan using order_items_order_id_idx on order_items oi  (cost=0.42..19.26 rows=4 width=8) (actual time=0.004..0.007 rows=3 loops=20)"
                                Index Cond: (order_id = o.order_id)"
                    ->  Index Scan using products_pkey on products p  (cost=0.14..0.16 rows=1 width=30) (actual time=0.002..0.002 rows=1 loops=61)"
                          Index Cond: (product_id = oi.product_id)"
              ->  Hash  (cost=15.40..15.40 rows=540 width=122) (actual time=0.025..0.025 rows=20 loops=1)"
                    Buckets: 1024  Batches: 1  Memory Usage: 10kB"
                    ->  Seq Scan on categories c  (cost=0.00..15.40 rows=540 width=122) (actual time=0.010..0.015 rows=20 loops=1)"
Planning Time: 1.173 ms"
Execution Time: 0.728 ms"
```