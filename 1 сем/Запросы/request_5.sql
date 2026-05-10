SELECT 
    ta.agency_name, 
    COUNT(toura.tour_agency_id) AS number_of_tour_agencies
FROM 
    TravelAgency ta
LEFT JOIN 
    TourAgency toura ON ta.agency_id = toura.agency_id
GROUP BY 
    ta.agency_id, ta.agency_name
HAVING 
    COUNT(toura.tour_agency_id) = (
        SELECT COUNT(toura2.tour_agency_id) AS cnt
        FROM TravelAgency ta2
        LEFT JOIN TourAgency toura2 ON ta2.agency_id = toura2.agency_id
        GROUP BY ta2.agency_id
        ORDER BY cnt DESC
        LIMIT 1
    )