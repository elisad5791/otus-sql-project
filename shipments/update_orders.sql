-- добавление идентификатора доставки к заказам. обновление 60000 записей
UPDATE orders
SET shipment_id = 
    CASE 
        WHEN order_id % 10000 <= 5 THEN (random() * 10)::integer + 1
        WHEN order_id % 10000 > 9995 THEN (random() * 10 + 9990)::integer
        ELSE order_id % 10000 + (random() * 5)::integer - (random() * 5)::integer
    END;