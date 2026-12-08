SELECT 
	prd_id
	,prd_key
	,REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') AS cat_id
	,prd_nm
	,prd_cost
	,prd_line
	,prd_start_dt
	,prd_end_dt
FROM bronze.crm_prd_info
WHERE
	REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') NOT IN
		(SELECT DISTINCT id FROM bronze.erp_px_cat_g1v2)
