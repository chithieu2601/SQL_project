WITH RouteCounts AS (
    SELECT 
        so.station_id,
        COUNT(DISTINCT so.route_id) AS total_routes
    FROM 
        station_orders so
    GROUP BY 
        so.station_id
),
MaxRoutes AS (
    SELECT 
        MAX(total_routes) AS max_routes
    FROM 
        RouteCounts
)
SELECT 
    s.station_name,
    so.route_id,
    r.line_id,
    rc.total_routes
FROM 
    station_orders so
JOIN 
    stations s ON so.station_id = s.station_id
JOIN 
    routes r ON so.route_id = r.route_id
JOIN 
    RouteCounts rc ON so.station_id = rc.station_id
JOIN 
    MaxRoutes mr ON rc.total_routes = mr.max_routes
ORDER BY 
    r.line_id ASC, so.route_id ASC;
