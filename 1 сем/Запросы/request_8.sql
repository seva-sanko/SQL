SELECT
    vt.vessel_type_class AS тип_судна,
    ct.cabin_type_level AS тип_каюты,
    COUNT(cab.cabin_id) AS количество_кают
FROM
    VesselType vt
CROSS JOIN 
    CabinType ct
LEFT JOIN
    Vessel v ON vt.vessel_type_id = v.vessel_type_id 
LEFT JOIN
    Cabin cab ON v.vessel_id = cab.vessel_id AND cab.cabin_type_id = ct.cabin_type_id 
GROUP BY
    vt.vessel_type_class,
    ct.cabin_type_level
ORDER BY
    тип_судна,
    тип_каюты;