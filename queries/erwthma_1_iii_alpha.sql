SELECT 
    DISTINCT v.id AS vessel_id,
    vt.description AS vessel_type
FROM 
    positions p
JOIN 
    vessels v ON p.vessel_id = v.id
JOIN 
    vessel_types vt ON v.type = vt.code
WHERE 
    p.speed > 30
ORDER BY 
    vessel_id DESC;