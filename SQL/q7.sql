SELECT
    tp.day_type,
    tp.period_start_time,
    rr.season,
    rr.line_id,
    s.station_name,
    MAX(rr.total_offs) AS max_total_offs
FROM
    rail_ridership rr
JOIN
    stations s
    ON rr.station_id = s.station_id
JOIN
    time_periods tp
    ON rr.time_period_id = tp.time_period_id
GROUP BY
    tp.day_type,
    tp.period_start_time,
    rr.season,
    rr.line_id,
    s.station_name
ORDER BY
    max_total_offs DESC
LIMIT 1;
