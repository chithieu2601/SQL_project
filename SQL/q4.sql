WITH RouteLengths AS (
    SELECT
        r.route_id,
        r.direction,
        r.route_name,
        COUNT(so.station_id) AS num_stations,
        SUM(so.distance_from_last_station_miles) AS total_length_miles
    FROM
        routes r
    JOIN
        station_orders so ON r.route_id = so.route_id
    WHERE
        r.line_id != 'green'
    GROUP BY
        r.route_id, r.direction, r.route_name
)
SELECT
    route_id || '|' || direction || '|' || route_name || '|' || num_stations || '|' || total_length_miles AS result
FROM
    RouteLengths
ORDER BY
    num_stations DESC,
    total_length_miles DESC;

