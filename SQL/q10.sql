WITH BypassRatio AS (
    SELECT 
        s.station_name,
        l.line_name,
        SUM(CAST(rr.average_flow AS REAL)) AS a,
        SUM(rr.average_ons + rr.average_offs) AS b,
        (SUM(CAST(rr.average_flow AS REAL)) - SUM(rr.average_ons + rr.average_offs)) / SUM(CAST(rr.average_flow AS REAL)) AS bypassed_ratio
    FROM 
        rail_ridership rr
    JOIN 
        stations s ON rr.station_id = s.station_id
    JOIN 
        lines l ON rr.line_id = l.line_id
    WHERE 
        rr.season = 'Fall 2019'
    GROUP BY 
        s.station_name, l.line_name
)
SELECT 
    station_name,
    line_name,
    MAX(bypassed_ratio) AS bypassed_ratio
FROM 
    BypassRatio
GROUP BY 
    line_name
ORDER BY 
    line_name ASC, bypassed_ratio DESC;

