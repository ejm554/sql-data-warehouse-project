USE DataWarehouse;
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
	-- Recaclulate each price value if invalid.
	  -- Assumes quantity is valid (A-02).
	CASE
		WHEN sls_price IS NULL OR sls_price <= 0
			THEN sls_sales / sls_quantity
		ELSE sls_price
	END AS sls_price,
	sls_quantity,
	-- Recaclulate each sales total if invalid.
	  -- Assumes negative price is a sign error (A-01).
	  -- Assumes quantity is valid (A-02).
	CASE 
		WHEN sls_sales IS NULL OR sls_sales <= 0 OR sls_sales != sls_quantity * ABS(sls_price)
			THEN sls_quantity * ABS(sls_price)
		ELSE sls_sales
	END AS sls_sales
FROM DataWarehouse.bronze.crm_sales_details
WHERE sls_quantity != 1