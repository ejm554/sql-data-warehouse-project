------------------------------------------------------------------
-- Related ISSUE(S)
--  - SDW-10: Unclear column names in sales details table (Closed)
-- The above are current as of 2026-12-24.
------------------------------------------------------------------
USE DataWarehouse;
INSERT INTO silver.crm_sales_details (
	sls_ord_num,
	sls_prd_key,
	sls_cust_id,
	sls_order_dt,
	sls_ship_dt,
	sls_due_dt,
	sls_unit_price,
	sls_quantity,
	sls_sales_amount
)
SELECT
	sls_ord_num,
	sls_prd_key,
	sls_cust_id,
	-- Convert each date to a date format, or NULL if invalid
	CASE
		WHEN sls_order_dt <= 0 OR LEN(sls_order_dt) != 8 THEN NULL
		ELSE CAST(CAST(sls_order_dt AS VARCHAR) AS DATE)
	END AS sls_order_dt,
	CASE
		WHEN sls_ship_dt <= 0 OR LEN(sls_ship_dt) != 8 THEN NULL
		ELSE CAST(CAST(sls_ship_dt AS VARCHAR) AS DATE)
	END AS sls_ship_dt,
	CASE
		WHEN sls_due_dt <= 0 OR LEN(sls_due_dt) != 8 THEN NULL
		ELSE CAST(CAST(sls_due_dt AS VARCHAR) AS DATE)
	END AS sls_due_dt,
	-- Recaclulate each unit price if invalid.
	  -- Assume quantity is valid (A-02).
	  -- Rename to "unit price" for clarity (SDW-10).
	CASE
		WHEN sls_price IS NULL OR sls_price <= 0
			THEN sls_sales / sls_quantity
		ELSE sls_price
	END AS sls_unit_price,
	sls_quantity,
	-- Recaclulate each extended sales amount if invalid.
	  -- Assume negative price is a sign error (A-01).
	  -- Assume quantity is valid (A-02).
	  -- Rename to "sales amount" for clarity (SDW-10).
	CASE 
		WHEN sls_sales IS NULL OR sls_sales <= 0 OR sls_sales != sls_quantity * ABS(sls_price)
			THEN sls_quantity * ABS(sls_price)
		ELSE sls_sales
	END AS sls_sales_amount
FROM DataWarehouse.bronze.crm_sales_details