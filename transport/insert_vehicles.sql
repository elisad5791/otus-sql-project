-- транспорт - 50 записей
INSERT INTO public.vehicles (
    vehicle_type_id, 
    capacity_kg, 
    capacity_m3, 
    status, 
    model,
    details
) VALUES
-- Small Vans (тип 1)
(1, 950, 7.5, 'busy', 'Mercedes Sprinter', '{"license_plate": "А123БВ777", "year": 2020, "last_maintenance": "2023-05-15", "fuel_type": "diesel", "mileage": 45000}'),
(1, 980, 7.8, 'free', 'Ford Transit', '{"license_plate": "В456УК178", "year": 2019, "last_maintenance": "2023-06-20", "fuel_type": "diesel", "mileage": 52000}'),
(1, 990, 8.0, 'busy', 'Volkswagen Crafter', '{"license_plate": "Е789ТТ198", "year": 2021, "last_maintenance": "2023-04-10", "fuel_type": "diesel", "mileage": 32000}'),
(1, 900, 7.0, 'repair', 'Fiat Ducato', '{"license_plate": "К321ОС777", "year": 2018, "last_maintenance": "2023-03-01", "fuel_type": "diesel", "mileage": 68000, "maintenance_notes": "Требуется замена тормозных колодок"}'),
(1, 1000, 8.0, 'free', 'Peugeot Boxer', '{"license_plate": "М555АВ123", "year": 2022, "last_maintenance": "2023-07-12", "fuel_type": "diesel", "mileage": 15000}'),

-- Medium Vans (тип 2)
(2, 1900, 14.0, 'busy', 'Mercedes Sprinter LWB', '{"license_plate": "Н777ХХ777", "year": 2020, "last_maintenance": "2023-05-30", "fuel_type": "diesel", "mileage": 48000}'),
(2, 1950, 14.5, 'free', 'Ford Transit Custom', '{"license_plate": "О123СС123", "year": 2021, "last_maintenance": "2023-06-15", "fuel_type": "diesel", "mileage": 35000}'),
(2, 1800, 13.5, 'inspection', 'Volkswagen LT', '{"license_plate": "Р456ММ456", "year": 2019, "last_maintenance": "2023-02-28", "fuel_type": "diesel", "mileage": 72000, "status_reason": "Списание по пробегу"}'),
(2, 2000, 15.0, 'free', 'Iveco Daily', '{"license_plate": "С789АА789", "year": 2018, "last_maintenance": "2023-08-01", "fuel_type": "diesel", "mileage": 65000}'),
(2, 1950, 14.8, 'busy', 'Renault Master', '{"license_plate": "Т321КК321", "year": 2022, "last_maintenance": "2023-07-20", "fuel_type": "diesel", "mileage": 12000}'),

-- Large Vans (тип 3)
(3, 3400, 24.0, 'free', 'Mercedes Sprinter XXL', '{"license_plate": "У555ВВ555", "year": 2021, "last_maintenance": "2023-06-10", "fuel_type": "diesel", "mileage": 38000}'),
(3, 3300, 23.5, 'busy', 'Volkswagen Crafter Maxi', '{"license_plate": "Ф123ЕЕ123", "year": 2020, "last_maintenance": "2023-05-25", "fuel_type": "diesel", "mileage": 52000}'),
(3, 3200, 22.0, 'repair', 'Ford Transit Jumbo', '{"license_plate": "Х456РР456", "year": 2019, "last_maintenance": "2023-04-18", "fuel_type": "diesel", "mileage": 61000, "maintenance_notes": "Замена масла и фильтров"}'),
(3, 3500, 25.0, 'busy', 'Fiat Ducato Maxi', '{"license_plate": "Ц789СС789", "year": 2022, "last_maintenance": "2023-08-05", "fuel_type": "diesel", "mileage": 18000}'),
(3, 3450, 24.5, 'free', 'Peugeot Boxer L4', '{"license_plate": "Ч321ММ321", "year": 2021, "last_maintenance": "2023-07-01", "fuel_type": "diesel", "mileage": 42000}'),

-- Light Trucks (тип 4)
(4, 4800, 38.0, 'busy', 'GAZon NEXT', '{"license_plate": "Ш555ТТ555", "year": 2020, "last_maintenance": "2023-06-12", "fuel_type": "diesel", "mileage": 55000}'),
(4, 4900, 39.0, 'free', 'КАМАЗ-4308', '{"license_plate": "Щ123УУ123", "year": 2021, "last_maintenance": "2023-07-15", "fuel_type": "diesel", "mileage": 32000}'),
(4, 4700, 37.5, 'free', 'Hyundai HD78', '{"license_plate": "Э456ФФ456", "year": 2019, "last_maintenance": "2023-05-20", "fuel_type": "diesel", "mileage": 68000}'),
(4, 5000, 40.0, 'inspection', 'Isuzu NQR', '{"license_plate": "Ю789ЛЛ789", "year": 2018, "last_maintenance": "2023-03-10", "fuel_type": "diesel", "mileage": 95000, "status_reason": "Авария, требуется ремонт"}'),
(4, 4950, 39.5, 'busy', 'Hino 300', '{"license_plate": "Я321ДД321", "year": 2022, "last_maintenance": "2023-08-10", "fuel_type": "diesel", "mileage": 15000}'),

-- Medium Trucks (тип 5)
(5, 11500, 58.0, 'busy', 'КАМАЗ-65115', '{"license_plate": "АА123БВ77", "year": 2020, "last_maintenance": "2023-06-25", "fuel_type": "diesel", "mileage": 85000}'),
(5, 12000, 60.0, 'free', 'Volvo FL', '{"license_plate": "ББ456УК17", "year": 2021, "last_maintenance": "2023-07-30", "fuel_type": "diesel", "mileage": 45000}'),
(5, 11000, 55.0, 'busy', 'MAN TGL', '{"license_plate": "ВВ789ТТ19", "year": 2019, "last_maintenance": "2023-05-15", "fuel_type": "diesel", "mileage": 72000}'),
(5, 10500, 52.0, 'repair', 'Scania P-series', '{"license_plate": "ГГ321ОС77", "year": 2018, "last_maintenance": "2023-04-05", "fuel_type": "diesel", "mileage": 98000, "maintenance_notes": "Плановый ремонт двигателя"}'),
(5, 12000, 60.0, 'free', 'Mercedes Atego', '{"license_plate": "ДД555АВ12", "year": 2022, "last_maintenance": "2023-08-15", "fuel_type": "diesel", "mileage": 25000}'),

-- Heavy Trucks (тип 6)
(6, 24000, 88.0, 'free', 'КАМАЗ-6520', '{"license_plate": "ЕЕ123ХХ77", "year": 2020, "last_maintenance": "2023-06-18", "fuel_type": "diesel", "mileage": 125000}'),
(6, 25000, 90.0, 'busy', 'Volvo FH', '{"license_plate": "ЖЖ456СС12", "year": 2021, "last_maintenance": "2023-07-22", "fuel_type": "diesel", "mileage": 65000}'),
(6, 23000, 85.0, 'busy', 'MAN TGX', '{"license_plate": "ЗЗ789ММ45", "year": 2019, "last_maintenance": "2023-05-10", "fuel_type": "diesel", "mileage": 95000}'),
(6, 22000, 82.0, 'inspection', 'Scania R-series', '{"license_plate": "ИИ321АА78", "year": 2018, "last_maintenance": "2023-03-20", "fuel_type": "diesel", "mileage": 150000, "status_reason": "Высокий пробег, списание"}'),
(6, 25000, 90.0, 'busy', 'Mercedes Actros', '{"license_plate": "КК555КК32", "year": 2022, "last_maintenance": "2023-08-20", "fuel_type": "diesel", "mileage": 30000}'),

-- Refrigerated Trucks (тип 7)
(7, 17500, 48.0, 'free', 'КАМАЗ-65201', '{"license_plate": "ЛЛ123ВВ55", "year": 2020, "last_maintenance": "2023-06-28", "fuel_type": "diesel", "mileage": 75000, "refrigerator": true, "temp_range": "-20°C to +12°C"}'),
(7, 18000, 50.0, 'busy', 'Volvo FL Refrigerated', '{"license_plate": "ММ456РР12", "year": 2021, "last_maintenance": "2023-07-25", "fuel_type": "diesel", "mileage": 40000, "refrigerator": true, "temp_range": "-25°C to +15°C"}'),
(7, 17000, 47.0, 'free', 'MAN TGL Refrigerated', '{"license_plate": "НН789СС78", "year": 2019, "last_maintenance": "2023-05-18", "fuel_type": "diesel", "mileage": 85000, "refrigerator": true, "temp_range": "-18°C to +10°C"}'),
(7, 16500, 45.0, 'repair', 'Scania P Refrigerated', '{"license_plate": "ОО444ГГ44", "year": 2018, "last_maintenance": "2023-07-20", "fuel_type": "diesel", "mileage": 110000, "refrigerator": true, "temp_range": "-22°C to +12°C", "maintenance_notes": "Проверка холодильной установки"}'),
(7, 18000, 50.0, 'free', 'Mercedes Atego Refrigerated', '{"license_plate": "ПП555ДД55", "year": 2022, "last_maintenance": "2023-08-25", "fuel_type": "diesel", "mileage": 20000, "refrigerator": true, "temp_range": "-30°C to +20°C"}'),

-- Flatbed Trucks (тип 8)
(8, 14500, 68.0, 'busy', 'КАМАЗ-65116', '{"license_plate": "РР666ЕЕ66", "year": 2020, "last_maintenance": "2023-10-02", "fuel_type": "diesel", "mileage": 80000, "flatbed": true, "bed_length": 7.5, "bed_width": 2.5}'),
(8, 15000, 70.0, 'busy', 'Volvo FMX', '{"license_plate": "СС777ЖЖ77", "year": 2021, "last_maintenance": "2023-09-05", "fuel_type": "diesel", "mileage": 45000, "flatbed": true, "bed_length": 8.0, "bed_width": 2.5}'),
(8, 14000, 65.0, 'free', 'MAN TGS Flatbed', '{"license_plate": "ТТ888ЗЗ88", "year": 2019, "last_maintenance": "2023-08-22", "fuel_type": "diesel", "mileage": 95000, "flatbed": true, "bed_length": 7.0, "bed_width": 2.4}'),
(8, 13500, 63.0, 'inspection', 'Scania G-series Flatbed', '{"license_plate": "УУ999ИИ99", "year": 2018, "last_maintenance": "2023-07-25", "fuel_type": "diesel", "mileage": 130000, "flatbed": true, "bed_length": 7.2, "bed_width": 2.4, "status_reason": "Требуется замена платформы"}'),
(8, 15000, 70.0, 'busy', 'Mercedes Arocs Flatbed', '{"license_plate": "ФФ000КК00", "year": 2022, "last_maintenance": "2023-10-05", "fuel_type": "diesel", "mileage": 25000, "flatbed": true, "bed_length": 8.2, "bed_width": 2.5}'),

-- Tanker Trucks (тип 9)
(9, 19500, 78.0, 'busy', 'КАМАЗ-65222', '{"license_plate": "ХХ111ЛЛ11", "year": 2020, "last_maintenance": "2023-10-08", "fuel_type": "diesel", "mileage": 90000, "tanker": true, "tank_volume": 25000, "material": "food"}'),
(9, 20000, 80.0, 'free', 'Volvo FH Tanker', '{"license_plate": "ЦЦ222ММ22", "year": 2021, "last_maintenance": "2023-09-10", "fuel_type": "diesel", "mileage": 50000, "tanker": true, "tank_volume": 30000, "material": "chemical"}'),
(9, 19000, 77.0, 'free', 'MAN TGX Tanker', '{"license_plate": "ЧЧ333НН33", "year": 2019, "last_maintenance": "2023-08-28", "fuel_type": "diesel", "mileage": 105000, "tanker": true, "tank_volume": 28000, "material": "fuel"}'),
(9, 18500, 75.0, 'repair', 'Scania R-series Tanker', '{"license_plate": "ШШ444ОО44", "year": 2018, "last_maintenance": "2023-08-01", "fuel_type": "diesel", "mileage": 140000, "tanker": true, "tank_volume": 26000, "material": "water", "maintenance_notes": "Проверка герметичности"}'),
(9, 20000, 80.0, 'free', 'Mercedes Actros Tanker', '{"license_plate": "ЩЩ555ПП55", "year": 2022, "last_maintenance": "2023-10-10", "fuel_type": "diesel", "mileage": 20000, "tanker": true, "tank_volume": 32000, "material": "milk"}'),

-- Cargo Scooters (тип 10)
(10, 145, 1.4, 'free', 'TAURUS Cargo Pro', '{"license_plate": "ЭЭ666РР66", "year": 2022, "last_maintenance": "2023-09-15", "fuel_type": "electric", "mileage": 5000, "battery_capacity": "5 kWh"}'),
(10, 150, 1.5, 'busy', 'NIU NQi GT Cargo Plus', '{"license_plate": "ЮЮ777СС77", "year": 2021, "last_maintenance": "2023-09-20", "fuel_type": "electric", "mileage": 8000, "battery_capacity": "4.5 kWh"}'),
(10, 140, 1.3, 'free', 'ZEV 7000 Cargo Max', '{"license_plate": "ЯЯ888ТТ88", "year": 2020, "last_maintenance": "2023-09-05", "fuel_type": "electric", "mileage": 12000, "battery_capacity": "4 kWh"}'),
(10, 130, 1.2, 'busy', 'Kumpan Cargo XL', '{"license_plate": "ААА999УУ99", "year": 2019, "last_maintenance": "2023-08-15", "fuel_type": "electric", "mileage": 15000, "battery_capacity": "3.5 kWh"}'),
(10, 150, 1.5, 'inspection', 'Niu BQi Cargo Pro', '{"license_plate": "БББ000ФФ00", "year": 2023, "last_maintenance": "2023-10-12", "fuel_type": "electric", "mileage": 2000, "battery_capacity": "5 kWh", "status_reason": "Повреждение аккумулятора"}');