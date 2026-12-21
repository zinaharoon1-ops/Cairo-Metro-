USE CairoMetro;
SELECT TOP 10 station_en, SUM(passenger_entries) AS total_entries
FROM vw_station_activity
GROUP BY station_en
ORDER BY total_entries DESC;