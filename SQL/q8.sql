WITH average_ons AS (
    SELECT
        ROUND(AVG(total_ons)) AS avg_ons
    FROM
        rail_ridership rr
    WHERE
        rr.season = 'Fall 2018'
        AND rr.line_id = 'orange'
        AND rr.direction = 0
        AND rr.time_period_id = 'time_period_01'
),
orange_line_data AS (
    SELECT
        s.station_name,
        rr.total_ons
    FROM
        rail_ridership rr
    JOIN
        stations s ON rr.station_id = s.station_id
    WHERE
        rr.season = 'Fall 2018'
        AND rr.line_id = 'orange'
        AND rr.direction = 0
        AND rr.time_period_id = 'time_period_01'
)
SELECT
    station_name || '|' || total_ons AS result
FROM
    orange_line_data
WHERE
    total_ons > (SELECT avg_ons FROM average_ons)
ORDER BY
    total_ons DESC,
    station_name ASC;
