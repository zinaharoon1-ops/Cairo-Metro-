USE CairoMetro;
GO
CREATE VIEW vw_station_activity AS
SELECT sa.activity_id, sa.activity_date, sa.activity_hour,
       sa.passenger_entries, sa.passenger_exits, sa.ticket_category,
       tp.price_egp,
       sa.passenger_entries * tp.price_egp AS est_revenue_egp,
       s.station_id, s.station_en, s.station_ar, s.is_interchange,
       l.line_id, l.line_name,
       CASE WHEN sa.activity_hour BETWEEN 7 AND 9 OR sa.activity_hour BETWEEN 16 AND 18
            THEN 'Peak' ELSE 'Off-Peak' END AS period_type
FROM station_activity sa
JOIN station_lines sl ON sa.station_line_id = sl.station_line_id
JOIN stations s       ON sl.station_id = s.station_id
JOIN lines l          ON sl.line_id = l.line_id
JOIN ticket_prices tp ON sa.ticket_category = tp.ticket_category;
GO
CREATE VIEW vw_trips AS
SELECT t.trip_id, t.trip_date, t.departure_hour, t.direction, t.delay_minutes,
       l.line_id, l.line_name,
       CASE WHEN t.delay_minutes = 0 THEN 'On time'
            WHEN t.delay_minutes <= 3 THEN 'Minor'
            WHEN t.delay_minutes <= 7 THEN 'Moderate'
            ELSE 'Severe' END AS delay_class
FROM trips t
JOIN lines l ON t.line_id = l.line_id;
GO
CREATE VIEW vw_incidents AS
SELECT i.incident_id, i.incident_type, i.resolution_minutes,
       v.activity_date, v.activity_hour, v.station_en, v.line_name
FROM incidents i
JOIN vw_station_activity v ON i.activity_id = v.activity_id;
GO

