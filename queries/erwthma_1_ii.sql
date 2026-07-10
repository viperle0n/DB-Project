SELECT 
   vt.description AS vessel_type,
   COUNT(DISTINCT v.id) AS plithos
FROM 
   vessels v
JOIN 
   vessel_types vt ON v.type = vt.code
WHERE 
   v.flag = 'Greece'
GROUP BY 
   vt.description;