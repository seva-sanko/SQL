SELECT
    vt.vessel_type_class AS тип_судна,
    COUNT(DISTINCT v.vessel_id) AS количество_судов,
    SUM(v.vessel_cabins_count) AS общее_количество_кают
FROM
    VesselType vt
LEFT JOIN
    Vessel v ON vt.vessel_type_id = v.vessel_type_id
GROUP BY
    vt.vessel_type_class
ORDER BY
    количество_судов DESC;
    