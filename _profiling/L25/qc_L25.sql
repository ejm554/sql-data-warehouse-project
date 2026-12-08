-- Check for duplicates or NULLs in Primary Key.
-- Expectation: No result
SELECT prd_id, COUNT(*) AS CountOfColumns
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL