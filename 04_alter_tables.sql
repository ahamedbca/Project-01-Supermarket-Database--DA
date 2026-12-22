-- Applies to future sales where the status is omitted. Existing rows stay unchanged.
ALTER TABLE supermarket_db.sales ALTER COLUMN sale_status SET DEFAULT 'Completed';
SHOW COLUMNS FROM supermarket_db.sales LIKE 'sale_status';
