SELECT COUNT(DISTINCT c.cruise_id) AS total_cruises
FROM Cruise c
JOIN CruiseTourAgency cta ON c.cruise_id = cta.cruise_id
JOIN TourAgency ta ON cta.tour_agency_id = ta.tour_agency_id
JOIN Cabin cab ON c.vessel_id = cab.vessel_id
JOIN CabinType ct ON cab.cabin_type_id = ct.cabin_type_id
WHERE ta.tour_agency_name = 'Турагентство 72' 
  AND ct.cabin_type_level = 'Люкс'; 