-- Check for NULLs or duplicates in Primary Key.
-- Expectation: No result
SELECT cst_id, COUNT(*) AS CountOfColumns
FROM [DataWarehouse].[silver].[crm_cust_info]
GROUP BY cst_id
HAVING cst_id IS NULL OR COUNT(*) > 1

-- Check for unwanted spaces in strings.
-- Expectation: No result
SELECT *
FROM [DataWarehouse].[silver].[crm_cust_info]
WHERE 
  cst_firstname != TRIM(cst_firstname)
  OR  
  cst_lastname != TRIM(cst_lastname)
  OR
  cst_gndr != TRIM(cst_gndr)
  OR
  cst_marital_status != TRIM(cst_marital_status)

-- Data standardization and consistency
--   (of low-cardinality columns)
-- Expectation: Standardized values, 
--   e.g., "n/a" vs NULL, "Female" vs "F"
SELECT DISTINCT cst_marital_status
FROM [DataWarehouse].[silver].[crm_cust_info]

SELECT DISTINCT cst_gndr 
FROM [DataWarehouse].[silver].[crm_cust_info]

-- All rows and records
-- Expectation: No unusual results, create date looks normal
SELECT * FROM [DataWarehouse].[silver].[crm_cust_info]
