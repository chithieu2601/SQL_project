SELECT
    s.station_name,
    SUM(ge.gated_entries) AS total_gated_entries
FROM
    gated_station_entries ge
JOIN
    stations s
    ON ge.station_id = s.station_id
WHERE
    ge.service_date BETWEEN '2021-06-01' AND '2021-08-31'
GROUP BY
    s.station_name
ORDER BY
    total_gated_entries DESC
LIMIT 1;
