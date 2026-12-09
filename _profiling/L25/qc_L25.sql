-- Check for duplicates or NULLs in Primary Key.
-- Expectation: No result
SELECT prd_id, COUNT(*) AS CountOfColumns
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL

-- Check for unwanted spaces in strings.
-- Expectation: No result
SELECT prd_nm, prd_line
FROM silver.crm_prd_info
WHERE 
	prd_nm != TRIM(prd_nm)
	OR prd_line != TRIM(prd_line)

-- Check for NULLs or Negative Numbers
-- Expectation: No result
SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL

-- Data Standardization & Consistency
-- Expectation: Friendly, standard names and one "n/a", but no NULLs
SELECT DISTINCT prd_line
FROM silver.crm_prd_info

-- Check for Invalid Order of Dates
-- Expectation: No result 
--	(A result indicates end date precedes corresponding start date)
SELECT prd_start_dt, prd_end_dt
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt

-- Check entire table
-- Expectation: Everything looks normal and consistent with business rules 
SELECT * FROM silver.crm_prd_info