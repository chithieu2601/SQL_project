WITH filtered_data AS (
    SELECT
        rr.season,
        rr.line_id,
        rr.direction,
        rr.total_ons
    FROM
        rail_ridership rr
    JOIN
        stations s ON rr.station_id = s.station_id
    JOIN
        routes r ON rr.line_id = r.line_id
    WHERE
        s.station_name = 'Kendall/MIT'
        AND r.route_name = 'Red Line'
        AND rr.time_period_id IN ('time_period_06', 'time_period_07')  
        AND rr.direction = 0
        AND rr.season IS NOT NULL  
)
SELECT
    season || '|' || line_id || '|' || direction || '|' || SUM(total_ons) AS result
FROM
    filtered_data
GROUP BY
    season, line_id, direction
ORDER BY
    season ASC, direction ASC;
