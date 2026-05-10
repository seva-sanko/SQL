SELECT
    operator_count AS количество_туроператоров_в_турфирме,
    COUNT(agency_id) AS количество_таких_турфирм
FROM (
    SELECT
        ta.agency_id,
        COUNT(DISTINCT t_op.tour_operator_id) AS operator_count
    FROM
        TravelAgency ta
    LEFT JOIN
        TourOperator t_op ON ta.agency_id = t_op.agency_id
    GROUP BY
        ta.agency_id
) AS AgencyOperatorCounts
GROUP BY
    operator_count
ORDER BY
    количество_таких_турфирм DESC, количество_туроператоров_в_турфирме DESC;