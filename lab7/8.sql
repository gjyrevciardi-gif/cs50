-- 8.sql
SELECT name
FROM songs
WHERE LOWER(name) LIKE '%feat.%';
