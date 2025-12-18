SELECT 
  l.line_name || '|' || r.direction_desc || '|' || s1.station_name || '|' || s2.station_name AS result
FROM 
  routes r
JOIN 
  lines l ON r.line_id = l.line_id
JOIN 
  stations s1 ON r.first_station_id = s1.station_id
JOIN 
  stations s2 ON r.last_station_id = s2.station_id
ORDER BY 
  l.line_name ASC, r.direction_desc ASC, s1.station_name ASC, s2.station_name ASC;
