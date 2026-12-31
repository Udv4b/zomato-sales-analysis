/*
==================================================
	Create Dimension: gold.dim_food
==================================================
*/
IF OBJECT_ID('gold.dim_food', 'V') IS NOT NULL
	DROP VIEW gold.dim_food;
GO

CREATE VIEW gold.dim_food AS
SELECT
	f_id AS food_id,
	item,
	veg_or_non_veg AS diet_type
FROM silver.food;
GO

/*
==================================================
	Create Dimension: gold.dim_menu
==================================================
*/
IF OBJECT_ID('gold.dim_menu', 'V') IS NOT NULL
	DROP VIEW gold.dim_menu;
GO

CREATE VIEW gold.dim_menu AS
SELECT
	menu_id,
	r_id AS restaurant_id,
	f_id AS food_id,
	cuisine,
	price
FROM silver.menu
GO

/*
==================================================
	Create Dimension: gold.dim_restaurant
==================================================
*/
IF OBJECT_ID('gold.dim_restaurant', 'V') IS NOT NULL
	DROP VIEW gold.dim_restaurant
GO

CREATE VIEW gold.dim_restaurant AS
SELECT
	id AS restaurant_id,
	name AS restaurant_name,
	Country AS country,
	city,
	rating,
	rating_count,
	cuisine,
	link,
	address
FROM silver.restaurant;
GO

/*
==================================================
	Create Dimension: gold.dim_users
==================================================
*/
IF OBJECT_ID('gold.dim_users', 'V') IS NOT NULL
	DROP VIEW gold.dim_users;
GO

CREATE VIEW gold.dim_users AS
SELECT
	user_id,
	name,
	Age AS age,
	Gender AS gender,
	Marital_Status AS marital_status,
	Occupation AS occupation
FROM silver.users;
GO

/*
==================================================
	Create Fact: gold.dim_users
==================================================
*/
IF OBJECT_ID('gold.fact_orders', 'V') IS NOT NULL
	DROP VIEW gold.fact_orders;
GO

CREATE VIEW gold.fact_orders AS
SELECT
    order_date,
    sales_qty AS sales_quantity,
    sales_amount,
    currency,
    user_id,
    r_id AS restaurant_id,
    CASE
        WHEN sales_qty > 0 AND COALESCE(sales_amount, 0) = 0 THEN 1
        ELSE 0
    END AS is_zero_amount_flag
FROM silver.orders;
