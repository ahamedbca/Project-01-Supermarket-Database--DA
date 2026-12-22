# Supermarket inventory and sales | MySQL

**Ahamed Hamza** · Project 01 · Database design

A supermarket needs to track incoming stock and customer receipts. A purchase records one product from one supplier. A sale records the cashier and payment details once, while its line items preserve the quantities, prices and discounts at checkout.

![Supermarket schema with delete actions](relationships.svg)

## Run in MySQL Workbench

Use MySQL 8.0.16 or later with InnoDB. Run each script separately and stop on any error.

- **Existing supermarket_db** — Run [07](07_verify_schema.sql) only to inspect the schema. If the sales status default still says 'value', run [04](04_alter_tables.sql) to change it to 'Completed'. Existing rows keep their original values.
- **New installation** — Use a clean MySQL instance without supermarket_db. Run [01](01_create_database.sql), [02](02_create_tables.sql), [03](03_constraints.sql), [04](04_alter_tables.sql) and [05](05_referential_actions.sql) once, in order. Verify with [07](07_verify_schema.sql).
- **Optional exercise** — In a separate session run [06](06_truncate_drop.sql). The temporary table starts with one row. TRUNCATE leaves zero rows and keeps its column. DROP removes the temporary table.

## Expected structure

| Table | Columns | One row represents |
|---|---:|---|
| categories | 3 | A product group |
| suppliers | 5 | A vendor |
| products | 8 | A catalogue item and current stock |
| purchases | 6 | A receipt of one product from a supplier |
| customers | 7 | A registered shopper |
| employees | 9 | A staff member |
| sales | 7 | A receipt, possibly for a walk-in shopper |
| sales_items | 6 | A product line on a receipt |

The fresh build defines 51 columns and 33 constraints across eight tables. Expect 8 primary keys, 7 unique constraints, 8 foreign keys and 10 enforced CHECK rules.

## Worked examples

- A quantity of 2 at ₹50 with a 10% discount gives ₹90. The discount is a percentage from 0 to 100 inclusive.
- A product can have zero units on hand. Each purchase or sale line needs at least one unit.
- A known selling price must be positive and at most ₹100,000. An unknown price can be NULL. Add NOT NULL if every product needs a price.
- Deleting a category can cascade to its products. If a receipt line references one of them, RESTRICT blocks the deletion. Test with disposable data only.

## Scope

This schema models a learning database. Stock and receipt totals need application logic or later SQL exercises to keep them synchronized. No customer data is included.
