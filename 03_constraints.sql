USE supermarket_db;
ALTER TABLE customers ADD CONSTRAINT customers_chk_1 CHECK (loyalty_points >= 0);
ALTER TABLE employees ADD CONSTRAINT employees_chk_1 CHECK (salary > 0);
-- NULL prices are allowed. These bounds apply to known prices.
ALTER TABLE products
    ADD CONSTRAINT chk_price_range CHECK (selling_price > 0 AND selling_price <= 100000),
    ADD CONSTRAINT chk_stock_range CHECK (stock_quantity BETWEEN 0 AND 10000);
ALTER TABLE purchases
    ADD CONSTRAINT purchases_chk_1 CHECK (quantity > 0),
    ADD CONSTRAINT purchases_chk_2 CHECK (purchase_price > 0);
ALTER TABLE sales ADD CONSTRAINT sales_chk_1 CHECK (total_amount > 0);
ALTER TABLE sales_items
    ADD CONSTRAINT sales_items_chk_1 CHECK (quantity > 0),
    ADD CONSTRAINT sales_items_chk_2 CHECK (unit_price > 0),
    ADD CONSTRAINT sales_items_chk_3 CHECK (discount BETWEEN 0 AND 100);
