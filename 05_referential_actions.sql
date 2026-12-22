USE supermarket_db;
-- Training example. Removing a category can also remove products.
ALTER TABLE products
    ADD CONSTRAINT fk_category FOREIGN KEY (category_id)
        REFERENCES categories(category_id) ON DELETE CASCADE,
    ADD CONSTRAINT fk_supplier FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id) ON DELETE SET NULL ON UPDATE CASCADE;

-- Preserve purchasing history using the InnoDB default (NO ACTION).
ALTER TABLE purchases
    ADD CONSTRAINT fk_purchase_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    ADD CONSTRAINT fk_purchase_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);

ALTER TABLE sales
    ADD CONSTRAINT fk_sales_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id) ON DELETE SET NULL,
    ADD CONSTRAINT fk_sales_employee FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id) ON DELETE RESTRICT;

ALTER TABLE sales_items
    ADD CONSTRAINT fk_item_sale FOREIGN KEY (sale_id) REFERENCES sales(sale_id) ON DELETE CASCADE,
    ADD CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT;
