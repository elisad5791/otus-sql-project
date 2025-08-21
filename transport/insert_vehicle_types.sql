-- типы транспортных средств - 10 записей
INSERT INTO public.vehicle_types (
    name, 
    description, 
    min_capacity_kg, 
    max_capacity_kg, 
    min_capacity_m3,
    max_capacity_m3
) VALUES 
-- Легковые автомобили
('Small Van', 'Compact delivery van for urban areas', 800, 1000, 6, 8),
('Medium Van', 'Mid-size van for regional deliveries', 1600, 2000, 12, 15),
('Large Van', 'Full-size van for heavy urban deliveries', 3000, 3500, 20, 25),

-- Грузовики
('Light Truck', 'Small truck for intercity deliveries', 4500, 5000, 35, 40),
('Medium Truck', 'Standard truck for regional logistics', 10000, 12000, 50, 60),
('Heavy Truck', 'Large truck for long-haul deliveries', 20000, 25000, 80, 90),

-- Спецтехника
('Refrigerated Truck', 'Temperature-controlled for perishables', 15000, 18000, 40, 50),
('Flatbed Truck', 'For oversized or bulky cargo', 10000, 15000, 60, 70),
('Tanker Truck', 'For liquid cargo transport', 15000, 20000, 70, 80),

-- Мототехника
('Cargo Scooter', 'Electric scooter for small urban deliveries', 100, 150, 1.0, 1.5);