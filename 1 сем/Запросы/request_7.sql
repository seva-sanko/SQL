SELECT
    c.client_id,
    c.client_full_name,
    COUNT(cta.tour_agency_id) AS number_of_agencies_contacted
FROM
    Client c
JOIN
    ClientTourAgency cta ON c.client_id = cta.client_id
GROUP BY
    c.client_id, c.client_full_name
HAVING
    COUNT(cta.tour_agency_id) > (
        SELECT
            COUNT(cta_specific.tour_agency_id)
        FROM
            Client cl_specific
        JOIN
            ClientTourAgency cta_specific ON cl_specific.client_id = cta_specific.client_id
        WHERE
            cl_specific.client_full_name = 'Николаев Марк Владимирович' 
        GROUP BY
            cl_specific.client_id 
    )
ORDER BY
    number_of_agencies_contacted DESC;
    
