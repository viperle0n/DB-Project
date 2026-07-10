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
    vt.description LIKE 'Cargo%'
    AND p.speed = 0
    AND p.t BETWEEN '2019-08-15 00:00:00' AND '2019-08-18 23:59:59'
ORDER BY
    vessel_id;