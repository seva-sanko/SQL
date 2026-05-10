SELECT DISTINCT ta.agency_name
FROM TravelAgency ta
JOIN TourAgency tour_ag ON ta.agency_id = tour_ag.agency_id
JOIN CruiseTourAgency cta ON tour_ag.tour_agency_id = cta.tour_agency_id
JOIN Cruise c ON cta.cruise_id = c.cruise_id
JOIN Vessel v ON c.vessel_id = v.vessel_id
JOIN ClientCruiseCabin b ON c.cruise_id = b.cruise_id
JOIN Client cl ON b.client_id = cl.client_id
WHERE v.vessel_name = '"Ветер"'
AND cl.client_full_name = 'Попова Полина Павеловна';
