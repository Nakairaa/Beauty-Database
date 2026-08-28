CREATE DATABASE beauty;

USE beauty;


-- Drop child tables first
-- Drop child tables first
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS customer_info;
DROP TABLE IF EXISTS product_info;

-- Drop parent tables
DROP TABLE IF EXISTS brand_info;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS store_info;
DROP TABLE IF EXISTS ref_table;


-- CREATING THE TABLES
-- =====================================================================================
CREATE TABLE categories(
	CatID varchar(6),
	c_name varchar(10) Not Null,
	sub_category varchar(15),
	PRIMARY KEY (CatID)
);

CREATE TABLE brand_info(
	BID varchar(4) NOT NULL,
	CatID varchar(6) NOT NULL,
	Name varchar(15) NOT NULL,
	Country varchar(15) NOT NULL,
	PRIMARY KEY (BID),
    FOREIGN KEY (CatID) REFERENCES categories(CatID)
);

CREATE TABLE product_info(
	PID varchar(4) NOT NULL,
    BID varchar(4) NOT NULL,
    CatID varchar(6) NOT NULL,
	Name varchar(35) Not Null,
    Product_desc varchar(100),
    Price_pound float(2) Not Null,
    Type varchar(15),
    Shade_colour varchar(10),
    PRIMARY KEY (PID),
    FOREIGN KEY (BID) REFERENCES brand_info(BID),
    FOREIGN KEY (CatID) REFERENCES categories(CatID)
);


CREATE TABLE customer_info(
	CustID varchar(7) NOT NULL,
	cust_name varchar(15) NOT NULL,
	gender char(3),
	Check (gender in('F', 'M', 'N/B')),
	age int NOT NULL,
	skin_type char(15),
	Check (skin_type in('sensitive', 'dry', 'oily', 'combination')),
	hair_type varchar(10)
);

CREATE TABLE sales(
	OID varchar(4) NOT NULL,
	CustID varchar(7) NOT NULL,
	pID varchar(4) NOT NULL,
	quantity int,
	t_price float(2),
	order_date Date,
	payment_type varchar(20),
	PRIMARY KEY (OID),
    FOREIGN KEY (PID) REFERENCES product_info(PID),
    FOREIGN KEY (CustID) REFERENCES customer_info(CustID)
);

CREATE TABLE reviews(
	RID varchar(4) NOT NULL,
	PID varchar(4) NOT NULL,
	CustID varchar(7) NOT NULL,
    rating DECIMAL(2, 1),
	date date,
    PRIMARY KEY (RID),
    FOREIGN KEY (PID) REFERENCES product_info(PID),
    FOREIGN KEY (CustID) REFERENCES Customer_info(CustID)
);

CREATE TABLE store_info(
    SID varchar(4) NOT NULL,
    name varchar (20)NOT NULL,
    isonline bool NOT NULL,
    location varchar (35),
    open_hours TIME,
    close_hours TIME,
    PRIMARY KEY (SID)
);

CREATE TABLE product_store (
    PID VARCHAR(10),
    SID VARCHAR(10),
    PRIMARY KEY (PID, SID),
    FOREIGN KEY (PID) REFERENCES product_info(PID),
    FOREIGN KEY (SID) REFERENCES store_info(SID)
);

CREATE TABLE ref_table(
col_name varchar(30),
description varchar(100)
);


-- INSERTING VALUES INTO THE TABLES
-- =====================================================================================
INSERT INTO categories (CatID, c_name, sub_category)
VALUES 
('Cat001', 'Makeup', 'Foundation'),
('Cat002', 'Skincare', 'Moisturizer'),
('Cat003', 'Haircare', 'Shampoo'),
('Cat004', 'Makeup', 'Lipstick'),
('Cat005', 'Skincare', 'Serum');

INSERT INTO brand_info (BID, CatID, Name, Country)
VALUES 
('BR01', 'Cat001', 'L''Oreal', 'France'),
('BR02', 'Cat002', 'Neutrogena', 'USA'),
('BR03', 'Cat003', 'Pantene', 'USA'),
('BR04', 'Cat004', 'Maybelline', 'USA'),
('BR05', 'Cat005', 'The Ordinary', 'Canada');


INSERT INTO product_info (PID, BID, CatID, Name, Product_desc, Price_pound, Type, Shade_colour)
VALUES 
('P001', 'BR01', 'Cat001', 'Infallible', 'Long-wearing full coverage foundation', 12.99, 'Liquid', 'Beige'),
('P002', 'BR02', 'Cat002', 'Hydro Boost Water Gel', 'Hydrating face moisturizer', 9.99, 'Gel', NULL),
('P003', 'BR03', 'Cat003', 'Pro-V Shampoo', 'Nourishing shampoo for damaged hair', 5.99, 'Liquid', NULL),
('P004', 'BR04', 'Cat004', 'SuperStay Lipstick', 'Long-lasting matte lipstick', 7.99, 'Matte', 'Red'),
('P005', 'BR05', 'Cat005', 'Hyaluronic Acid 2% + B5', 'Hydrating serum with hyaluronic acid', 6.80, 'Serum', NULL);

INSERT INTO customer_info (CustID, cust_name, gender, age, skin_type, hair_type, PID)
VALUES 
('Cust001', 'Alice', 'F', 28, 'combination', 'straight', 'P001'),
('Cust002', 'John', 'M', 32, 'oily', 'curly', 'P003'),
('Cust003', 'Emma', 'F', 25, 'sensitive', 'wavy', 'P002'),
('Cust004', 'Lucas', 'M', 30, 'dry', 'straight', 'P005'),
('Cust005', 'Sophia', 'F', 29, 'combination', 'curly', 'P004');

INSERT INTO sales (OID, CustID, PID, quantity, t_price, order_date, payment_type)
VALUES 
('O001', 'Cust001', 'P001', 1, 12.99, '2024-09-01', 'Credit Card'),
('O002', 'Cust002', 'P003', 2, 11.98, '2024-09-05', 'PayPal'),
('O003', 'Cust003', 'P002', 1, 9.99, '2024-09-07', 'Debit Card'),
('O004', 'Cust004', 'P005', 1, 6.80, '2024-09-10', 'Credit Card'),
('O005', 'Cust005', 'P004', 2, 15.98, '2024-09-12', 'Credit Card');

INSERT INTO reviews (RID, PID, CustID, rating, date)
VALUES 
('R001', 'P001', 'Cust001', 4.5, '2024-09-02'),
('R002', 'P003', 'Cust002', 4.0, '2024-09-06'),
('R003', 'P002', 'Cust003', 5.0, '2024-09-08'),
('R004', 'P005', 'Cust004', 4.8, '2024-09-11'),
('R005', 'P004', 'Cust005', 4.7, '2024-09-13');

INSERT INTO store_info (SID, name, isonline, location, open_hours, close_hours)
VALUES 
('S001', 'Beauty Hub', TRUE, NULL, NULL, NULL),
('S002', 'Cosmetics World', FALSE, '123 High Street, London', '09:00:00', '20:00:00'),
('S003', 'Skincare Central', TRUE, NULL, NULL, NULL),
('S004', 'Haircare Heaven', FALSE, '456 Market Road, Manchester', '10:00:00', '18:00:00'),
('S005', 'Makeup Palace', TRUE, NULL, NULL, NULL);

INSERT INTO product_store (PID, SID)
VALUES
('P001', 'S001'),
('P002', 'S002'),
('P003', 'S003'),
('P004', 'S004'),
('P005', 'S005');

INSERT INTO ref_table (col_name, description)
VALUES
-- Product Information
('Product ID', 'Unique identifier for each product'),
('Product Name', 'Name of the product'),
('Brand Name', 'The company or brand that manufactures the product'),
('Category', 'Type of product'),
('Sub-category', 'More specific type of product'),
('Product Description', 'Detailed description of the product''s purpose and features'),
('Price', 'The price of the product'),
('Skin''Hair Type', 'Recommended skin or hair type'),
('Shade''Color', 'For makeup products like foundation or lipstick'),

-- Brand Information
('Brand ID', 'Unique identifier for each brand'),
('Brand Name', 'Name of the brand'),
('Brand Country', 'Country of origin of the brand'),

-- Product Reviews
('Review ID', 'Unique identifier for each review (e.g., R001, R002)'),
('Rating', 'Star rating out of 5'),
('Review Date', 'Date when the review was written'),

-- Customer Information
('Customer ID', 'Unique identifier for each customer'),
('Customer Name', 'Name of the customer (optional, could be anonymised)'),
('Gender', 'Gender of the customer'),
('Age', 'Age of the customer'),
('Skin Type', 'Skin type of the customer'),
('Hair Type', 'Hair type of the customer'),
('Purchase History', 'List of products previously bought by the customer'),

-- Sales Information
('Order ID', 'Unique identifier for each purchase transaction'),
('Total Price', 'Total cost of the transaction'),
('Order Date', 'Date of the transaction'),
('Payment Method', 'Method of payment'),
('Shipping Address', 'Full shipping address for the purchase'),

-- Store Information
('Store ID', 'Unique identifier for each store'),
('Store Name', 'Name of the physical store'),
('Location', 'Store location or address'),
('Operating Hours', 'Store opening and closing times'),
('isOnline', 'true if the store is available online, False if not');


-- SELECT
-- ===================================================================================== 
-- Show all the information for the Maybelline products
SELECT p.*, b.name, b.country 
FROM product_info as p
	JOIN brand_info as b
	ON p.BID = b.bid
    WHERE b.name =  "Maybelline";
    

SELECT * FROM reviews;
SELECT * FROM product_info;
SELECT * FROM store_info;

-- SUB-QUERY
-- =====================================================================================
-- Retrieve the names, sub-category and price of all products that 
-- have a price lower than the average price of products in the category "Skincare" 

SELECT p.name, c.sub_category, p.Price_pound
FROM product_info AS p, categories AS c
where 
	p.Price_pound < (SELECT
					AVG(p2.Price_pound)
					FROM product_info AS p2
					JOIN categories AS c2 
						ON p2.CatID = c2.CatID
						WHERE c2.c_name = "Skincare"
					);

-- JOINS
-- =====================================================================================
-- show all the products that are on online stores and their customer ratings
SELECT p.PID, p.name, c.sub_category, p.Product_desc, p.Price_pound, p.Type, p.Shade_colour, r.rating
FROM product_info AS p
		JOIN
		reviews AS r
		ON
		p.PID = r.PID
			JOIN
			categories AS c
			ON
			c.CatID = p.CatID
				JOIN 
				product_store AS ps
				ON 
				p.PID = ps.PID
					JOIN
					store_info AS s
					ON 
					ps.SID = s.SID
		WHERE s.isonline = TRUE;
    
    
-- VIEWS
-- =====================================================================================
    CREATE OR REPLACE VIEW vw_product_summary AS
SELECT
    p.pID AS Product_ID,
    p.Name AS Product_Name,
    p.Price_pound AS Price,
    p.Type AS Product_Type,
    p.Shade_colour AS Shade_Colour,
    c.c_name AS Category,
    c.sub_category AS Sub_Category,
    b.Name AS Brand_Name,
    b.Country AS Brand_Country,
    IFNULL(AVG(r.rating), 0) AS Avg_Rating
FROM
    product_info p
JOIN
    categories c ON p.CatID = c.CatID
JOIN
    brand_info b ON p.BID = b.BID
LEFT JOIN
    reviews r ON p.PID = r.PID
GROUP BY
    p.pID, p.Name, p.Price_pound, p.Type, p.Shade_colour, c.c_name, c.sub_category, b.Name, b.Country;
    
    SELECT * FROM vw_product_summary;
    

 CREATE OR REPLACE VIEW vw_product_info
 AS
 SELECT
 p.PID, p.name, c.sub_category, p.Product_desc, p.Price_pound, p.Type, p.Shade_colour
 FROM
 product_info AS p
 JOIN 
 categories AS c
 ON
 p.CatID = c.CatID;
 
 -- Viewing views table
 SELECT *
 FROM vw_product_info;
 
-- Query views table


-- FUNCTION
-- =====================================================================================
-- Create a stored function applies a x% discount to the product's price.  
 
 DELIMITER //
 CREATE FUNCTION apply_discount(p_ID VARCHAR(4), percentage decimal(10,2))
 RETURNS decimal(10, 2)
 READS SQL DATA  -- information about the nature of the stored function
 BEGIN
	DECLARE orig_price DECIMAL(10, 2);
    DECLARE dis_price DECIMAL(10, 2);

    -- Get the original price from the product_info table
    SELECT Price_pound INTO orig_price
    FROM product_info
    WHERE PID = p_ID;

    -- Calculate the discounted price (10% discount)
    SET dis_price = orig_price * (1 - (percentage/100));

    -- Return the discounted price
    RETURN dis_price;
END //
DELIMITER ;

-- Apply discount
SELECT 
    p.Name, c.sub_category,
    p.Price_pound AS Original_Price,
    apply_discount(p.PID, 5) AS 5_Percent_Discount,
    apply_discount(p.PID, 22) AS 22_Percent_Discount
FROM 
    product_info AS p, categories AS c
    WHERE p.CatID = c.CatID;

SELECT * FROM categories;
SELECT * FROM Product_info;


-- GROUP BY, HAVING
-- =====================================================================================
-- Write a query to find all product categories (c_name) that have an 
-- average product price (Price_pound) greater than £10. Show the category name, 
-- the average price of products in that category, and the number of products in each category.
SELECT c.c_name, AVG(p.Price_pound) AS avg_Price, COUNT(c.c_name) AS num_Products
FROM categories AS c
JOIN
 Product_info as p
ON c.CatID = p.CatID
GROUP BY 
    c.c_name
HAVING AVG(p.Price_pound) > 10;

-- PROCEDURE
-- =====================================================================================
DELIMITER //
DROP PROCEDURE IF EXISTS GetProductDetails;

CREATE PROCEDURE GetProductDetails(IN p_id VARCHAR(4))
BEGIN
    SELECT 
		p.pID AS Product_ID, p.Name AS Product_Name, p.Price_pound AS Price, p.Type AS Product_Type, p.Shade_colour AS Shade_Colour,
		c.c_name AS Category, c.sub_category AS Sub_Category,
        b.Name AS Brand_Name, b.Country AS Brand_Country,
        AVG(r.rating) AS Avg_Rating
    FROM
        product_info p
    JOIN
        categories c ON p.CatID = c.CatID
    JOIN
        brand_info b ON p.BID = b.BID
    LEFT JOIN
        reviews r ON p.PID = r.PID
    WHERE
        p.PID = p_id
    GROUP BY
        p.PID, p.Name, p.Price_pound, p.Type, p.Shade_colour, c.c_name, c.sub_category, b.Name, b.Country;
END //
DELIMITER ;

CALL GetProductDetails('P005');

-- TRIGGER
-- =====================================================================================
-- Create table log
CREATE TABLE order_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(4),
    customer_id VARCHAR(7),
    product_id VARCHAR(4),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create the trigger
DELIMITER //
CREATE TRIGGER after_order_insert
AFTER INSERT ON sales
FOR EACH ROW
BEGIN
    INSERT INTO order_logs (order_id, customer_id, product_id)
    VALUES (NEW.oID, NEW.CustID, NEW.pID);
END //
DELIMITER ;

-- Run trigger
INSERT INTO sales (oID, CustID, pID, quantity, t_Price, order_Date, payment_type)
VALUES ('O006', 'Cust002', 'P001', 2, 49.98, '2024-10-01', 'Credit Card');

-- EVENTS:
-- =====================================================================================
-- Enable the event scheduler on MYSQL using this:
SET GLOBAL event_scheduler = ON;

-- Create the event which deletes log entries older than 30 days from ‘log_orders’
DELIMITER //
CREATE EVENT IF NOT EXISTS delete_old_logs
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    DELETE FROM order_logs
    WHERE log_time < NOW() - INTERVAL 30 DAY;
END//