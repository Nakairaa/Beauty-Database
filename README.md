# Ecommerce Database and Analysis Portfolia

## Project Overview
A relational database modelling a beauty product retail business, demonstrating 
data modelling, SQL queries, and database automation.

## Schema Design

### Tables
- **categories**: Product categories (Makeup, Skincare, Haircare)
- **brand_info**: Brand details and country of origin
- **product_info**: Individual products with pricing, type, shade
- **customer_info**: Customer demographics and preferences
- **sales**: Transaction records (orders)
- **reviews**: Product ratings and feedback
- **store_info**: Physical and online store information
- **product_store**: Junction table linking products to stores
- **order_logs**: Audit log for order inserts (created by trigger)

### Relationships
## ER Diagram
![Database Schema](ER_Diagram.png)
- One brand → Many products
- One category → Many products
- One customer → Many orders
- One product → Many reviews
- One product → Many stores (M:N via product_store)

### Design Decisions
- Normalisation: 3NF (no redundancy, all dependencies on primary key)
- Customer purchase history tracked via sales table, not stored field
- Online/physical stores tracked separately (isonline boolean flag)
- Order audit trail automated via trigger

## Implemented Features

✅ 8 relational tables with PK/FK constraints
✅ 3 types of joins (INNER, LEFT, multiple JOINs)
✅ 2 views for multi-table queries
✅ Stored function: `apply_discount()` for price calculations
✅ Subquery example: Finding products below category average price
✅ ER diagram included
✅ Stored procedure: `GetProductDetails()` retrieves full product info
✅ Trigger: `after_order_insert` logs all new orders to audit table
✅ Event: `delete_old_logs` auto-deletes logs older than 30 days
✅ View with 4 tables: `vw_product_summary` joins products, categories, brands, reviews
✅ GROUP BY/HAVING: Finding categories with avg price > £10

## How to Use

### Setup
1. Open MySQL/MariaDB
2. Run the entire SQL script to create database, tables, and sample data
3. Verify: `SELECT * FROM product_info;` should return 5 products

### Explore the Data
```sql
-- View product summary with ratings
SELECT * FROM vw_product_summary;

-- Get details for a specific product
CALL GetProductDetails('P001');

-- Find discounted prices
SELECT apply_discount('P001', 20) AS price_with_20pct_discount;

-- Analyse product performance by category
SELECT c_name, AVG(avg_Price) AS category_avg_price, num_Products
FROM (SELECT c.c_name, AVG(p.Price_pound) AS avg_Price, COUNT(*) AS num_Products
      FROM categories c JOIN product_info p ON c.CatID = p.CatID GROUP BY c.c_name) AS cat_summary
WHERE avg_Price > 10;
```

## Skills Demonstrated
- Relational database design and normalisation
- SQL: Joins, subqueries, aggregations, CTEs
- Database objects: views, procedures, functions, triggers, events
- Data validation and audit logging
- Query optimisation and performance thinking

## Tools Used
- SQL (MySQL 8.0)
- ER Diagram design
- Relational modelling
