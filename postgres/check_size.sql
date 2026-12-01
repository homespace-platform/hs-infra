SELECT relname AS bang,
       n_live_tup AS so_dong_uoc_tinh,
       pg_size_pretty(pg_total_relation_size(relid)) AS dung_luong
FROM pg_stat_user_tables
ORDER BY n_live_tup DESC
LIMIT 20;

SELECT count(*) FROM listing_nearby_places;