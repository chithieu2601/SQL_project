SELECT
    s1.station_id AS current_station_id,
    s1.route_id,
    s1.distance_from_last_station_miles AS distance
FROM
    station_orders s1
JOIN
    station_orders s2
    ON s1.route_id = s2.route_id
    AND s1.stop_order = s2.stop_order + 1
WHERE
    s1.distance_from_last_station_miles >= 1
ORDER BY
    s1.distance_from_last_station_miles DESC,
    s1.route_id ASC,
    s1.station_id ASC;
