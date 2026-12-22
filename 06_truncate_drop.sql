-- Optional exercise. Use a fresh session, outside a transaction. TRUNCATE commits implicitly.
USE supermarket_db;
CREATE TEMPORARY TABLE ddl_receipt_practice AS SELECT 101 AS sale_id;
SELECT COUNT(*) AS before_truncate FROM ddl_receipt_practice;
TRUNCATE TABLE ddl_receipt_practice;
SELECT COUNT(*) AS after_truncate FROM ddl_receipt_practice;
SHOW COLUMNS FROM ddl_receipt_practice;
DROP TEMPORARY TABLE IF EXISTS ddl_receipt_practice;
