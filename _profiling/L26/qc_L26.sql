-- Check for invalid order dates.
SELECT
	NULLIF(sls_order_dt, 0) AS sls_order_dt
FROM silver.crm_sales_details 
WHERE 
	sls_order_dt <= 0  -- Negative date value or equal to 0
	OR LEN(sls_order_dt) != 8  -- Not eight digits, thus invalid date
	OR sls_order_dt <= 19500101  -- Start of business date range
	OR sls_order_dt >= 20500101  -- End of business date range

-- Check for invalid ship dates.
SELECT
	NULLIF(sls_ship_dt, 0) AS sls_ship_dt
FROM silver.crm_sales_details 
WHERE 
	sls_ship_dt <= 0  -- Negative date value or equal to 0
	OR LEN(sls_ship_dt) != 8  -- Not eight digits, thus invalid date
	OR sls_ship_dt <= 19500101  -- Start of business date range
	OR sls_ship_dt >= 20500101  -- End of business date range

-- Check for invalid due dates.
SELECT
	NULLIF(sls_due_dt, 0) AS sls_due_dt
FROM silver.crm_sales_details 
WHERE 
	sls_due_dt <= 0  -- Negative date value or equal to 0
	OR LEN(sls_due_dt) != 8  -- Not eight digits, thus invalid date
	OR sls_due_dt <= 19500101  -- Start of business date range
	OR sls_due_dt >= 20500101  -- End of business date range

-- Check for invalid sequence of dates.
  -- Example: Where the order date is later than the shipping date or due date
SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt

-- Check Data Consistency: Between Sales, Quantity, and Price
  -- >> Sales = Quantity * Price
  -- >> Values must not be NULL, zero, or negative.
SELECT DISTINCT
	sls_sales_amount,
	sls_quantity,
	sls_unit_price
FROM silver.crm_sales_details
WHERE 
	sls_sales_amount != sls_quantity * sls_unit_price
	OR sls_sales_amount IS NULL OR sls_quantity IS NULL OR sls_unit_price IS NULL
	OR sls_sales_amount <= 0 OR sls_quantity <= 0 OR sls_unit_price <= 0
ORDER BY 
	--sls_sales_amount
	sls_quantity DESC
	--sls_unit_price

-- Check all rows and columns.
SELECT * FROM silver.crm_sales_details