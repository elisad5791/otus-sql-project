-- скрипты для Grafana

--активные подключения
SELECT 
    pid,
    usename AS username,
    application_name,
    client_addr AS client_ip,
    backend_start
FROM pg_stat_activity
WHERE state = 'active';

-- топ самых долгих запросов
SELECT 
    query, 
    mean_time,
    total_time, 
    calls
FROM pg_stat_statements 
ORDER BY mean_time DESC 
LIMIT 10;

-- запросы с наибольшим кол-вом вызовов
SELECT 
    query, 
    calls, 
    total_time 
FROM pg_stat_statements 
ORDER BY calls DESC 
LIMIT 10;

-- запросы, читающие больше всего данных
SELECT 
    query, 
    shared_blks_read + temp_blks_read AS total_read,
    shared_blks_hit AS cache_hits
FROM pg_stat_statements 
ORDER BY total_read DESC 
LIMIT 10;

-- размеры таблиц
SELECT 
  schemaname as schema,
  relname as table_name,
  pg_size_pretty(pg_total_relation_size(relid)) as total_size,
  pg_size_pretty(pg_relation_size(relid)) as table_size,
  pg_size_pretty(pg_total_relation_size(relid) - pg_relation_size(relid)) as index_size,
  n_live_tup as live_rows,
  n_dead_tup as dead_rows
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 20;