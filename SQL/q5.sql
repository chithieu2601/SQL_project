SELECT
    s.station_name,
    rr.season,
    AVG(rr.number_service_days) AS avg_service_days
FROM
    rail_ridership rr
JOIN
    stations s
    ON rr.station_id = s.station_id
GROUP BY
    s.station_name,
    rr.season
ORDER BY
    avg_service_days DESC,
    rr.season ASC,
    s.station_name ASC;
