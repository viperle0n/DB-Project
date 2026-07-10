SELECT 
    DATE(p.t) AS hmeromhnia,
    COUNT(DISTINCT p.id) AS plithos
FROM 
    positions p
JOIN 
    vessels v ON p.vessel_id = v.id
JOIN 
    vessel_Types vt ON v.type = vt.code
WHERE 
    vt.description LIKE 'Passenger%'
    AND p.t BETWEEN '2019-08-12 00:00:00' AND '2019-08-18 23:59:59'
GROUP BY 
    hmeromhnia
ORDER BY 
    hmeromhnia;