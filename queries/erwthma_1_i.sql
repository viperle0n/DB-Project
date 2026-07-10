SELECT 
    DATE(p.t) AS hmeromhnia,
    COUNT(DISTINCT p.id) AS plithos
FROM 
    positions p
WHERE
    p.lon IS NOT null
GROUP BY 
    hmeromhnia
ORDER BY 
    plithos DESC;