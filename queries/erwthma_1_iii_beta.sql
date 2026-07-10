SELECT 
    vt.description AS vessel_type,
    COUNT(DISTINCT v.id) AS plithos
FROM 
    positions p
JOIN 
    vessels v ON p.vessel_id = v.id
JOIN 
    vessel_types vt ON v.type = vt.code
WHERE 
    p.speed > 30
GROUP BY 
    vessel_type
ORDER BY 
    plithos DESC;