# CIIT MotoShop Database

by Elyjah Andres & John Jeboei Derit of CS105 - 7


A CS105 Information Management project for a hypothetical SME motorcycle shop with a warehouse garage. This database tracks stock, customers, employees, and sales.

| Table | What it stores |
| --- | --- |
| `motorcyles` | Motorcycle models, specifications, stock, cost, and selling price. The spelling matches the SQL dump. |
| `products` | Shop supplies and accessories, including oils, coolants, and helmets. |
| `customers` | Customer names, contact details, and addresses. |
| `employees` | Staff contact details, job titles, employment status, and salaries. |
| `orders` | Customer, handling employee, item, quantity, unit price, date, and status for each order. |

## Import in phpMyAdmin

1. Create and select an empty database named `ciitmotoshop`.
2. Import `ciitmotoshop.sql` to create the five tables and load 85 motorcycle models.
3. Import `ciitmotoshop_relationships.sql` once to add the order primary key, foreign keys, and inventory validation triggers.
4. To load the sample sales, run the customer, employee, and product inserts first, followed by the order insert.

## How orders work

Each order records one kind of item and can contain multiple units. `customer_id` and `employee_id` identify who bought it and who handled the sale. The triggers use `item_type` to look up `item_id` in `motorcyles` for `Motorcycle` or `products` for `Product`.

The sample statuses are `Pending`, `Sold`, and `Cancelled`. `unit_price` stores the selling price at the time of the order. To see completed sales and their totals in Philippine pesos, run:

```sql
SELECT order_id, order_date, quantity, unit_price,
       quantity * unit_price AS sale_total
FROM orders
WHERE status = 'Sold'
ORDER BY order_date, order_id;
```
